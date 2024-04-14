From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Sun, 14 Apr 2024 17:17:25 +0000
Message-ID: <286134.c2054125829@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#issuecomment-2054125829
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it a matter of building it for 4 different RIDs or are these the bootstrap pre-built CentOS packages?

The bootstrap packages are also only for one RID, I believe, but it's the `.packages` ones that are the problem.  For source sdks they are built with the sdk, and for binary sdks they are pulled from nuget using the list in `update.sh`.

> Given that the source-built distribution should be able to cross-build, I believe we should find a way to add to it the packages for other RIDs.

I think there are two main routes we could go down for `fetch-deps`:

1. restore for all RIDs and track dependencies for all of them
2. restore only the current RID and infer the dependencies for the others

(1) is what we currently do for the default `fetch-deps`, and (2) is what we do for the source-built sdk `fetch-deps`.

Assuming we continue with (1), we need a way to make `fetch-deps` aware of the available packages on all RIDs.  There are a couple ways we could do this:

- cross-build and use those (I did a little testing of cross-built sdks, and it was not very promising)
- use the binary (nuget) ones

Some other random thoughts:

- we should probably be filtering dependencies by RID to reduce the build closure size
- what happens if you depend on another (nix) package for dependencies, but it can't be built in cross?

The best option for short-term progress is probably pulling in the nuget packages for the cross targets, but only in `fetch-deps`, not actual builds.
