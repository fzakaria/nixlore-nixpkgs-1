From: "BrainWart" <BrainWart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Sun, 22 Sep 2024 23:43:14 +0000
Message-ID: <342670.c2367020969@nixpkgs.nixlore.dev>
In-Reply-To: <342670@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#issuecomment-2367020969
X-GitHub-Login: BrainWart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are a few things I'm worried about:
> 
> - the hard-coded nuget.org thing

This is a concern of mine as well. I have made half a start at it with updating `fetch-nupkg` to optionally take multiple urls.

My thoughts for the next steps are to look up the nuget configs and build urls for each source in the same order they're defined. 

> - losing the ability to provide packages from nixpkgs

Could we put the package's store location in the sources? I'm not sure how that could be included in the build from fresh.

> - pulling in packages don't actually need

There is some of that at the moment. We are only grabbing packages for the specified project and its project references at the moment though. I wouldn't think that includes many more packages than needed.

> - missing packages we do need (e.g. `dotnet tool restore`?)

I hadn't considered .NET tools.

> I also noticed that the lockfiles don't seem to include any runtime packages.  Usually those are covered by `dotnet-sdk.packages`, but there are quite a few things in nixpkgs that still have explicit references to them, likely because of versioning weirdness.

I'm not sure what you mean here. Are runtime dependencies not copied to the build folder and included by default in .NET?

> Also, are we doing anything with the framework/RID information in the lockfiles, like:
> 
> ```
>     "net8.0/linux-musl-x64": {
> ```
> ?

Currently, the RID information is dropped and all of the packages are pulled.

> I'd like to get per-RID dependencies working at some point in `nugetDeps`, and maybe this is a good prototype for it.

I can take a look at being more careful with that info. Is Bicep still a good candidate for this or do you have another in mind?
