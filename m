From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Sun, 14 Apr 2024 17:36:00 +0000
Message-ID: <286134.c2054129915@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#issuecomment-2054129915
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The bootstrap packages are also only for one RID, I believe, but it's the `.packages` ones that are the problem.  For source sdks they are built with the sdk, and for binary sdks they are pulled from nuget using the list in `update.sh`.

I see, and in this case would we be able to pull from nuget for the other RIDs? Given that we do not have a way of joining build results from different builders in Nix and even if we had, that would totally rule out the people who want to manually build it from scratch.

> I think there are two main routes we could go down for `fetch-deps`:
> 
> 1. restore for all RIDs and track dependencies for all of them
> 2. restore only the current RID and infer the dependencies for the others
> 
> (1) is what we currently do for the default `fetch-deps`, and (2) is what we do for the source-built sdk `fetch-deps`.
> 
> Assuming we continue with (1), we need a way to make `fetch-deps` aware of the available packages on all RIDs.  There are a couple ways we could do this:l
> 
> - cross-build and use those (I did a little testing of cross-built sdks, and it was not very promising)
> - use the binary (nuget) ones
> 
> Some other random thoughts:
> 
> - we should probably be filtering dependencies by RID to reduce the build closure size
> - what happens if you depend on another (nix) package for dependencies, but it can't be built in cross?
> 
> The best option for short-term progress is probably pulling in the nuget packages for the cross targets, but only in `fetch-deps`, not actual builds.
>  

Here I believe we have a few issues as well:

1. If we filter the deps by RID, wouldn't that mean that we'd have a different `deps.nix` per RID?
  How would we detect for which RID a given package is?
  Wouldn't that require a modification or even a rewrite of `nuget-to-nix`?
2. Is `fetch-deps` really the only thing we have to worry about? What about command line cross builds?

Other than these I believe restoring just the packages for the target system would indeed be ideal and reduce closure size significantly.
