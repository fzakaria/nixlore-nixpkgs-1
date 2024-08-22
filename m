From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `testFilters` arg
Date: Thu, 22 Aug 2024 18:53:04 +0000
Message-ID: <336571.rc1727657896@nixpkgs.nixlore.dev>
In-Reply-To: <336571.patch.1c379e3a5724@nixpkgs.nixlore.dev>
References: <336571@nixpkgs.nixlore.dev> <336571.patch.1c379e3a5724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336571#discussion_r1727657896
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -118,6 +118,7 @@ For more detail about managing the `deps.nix` file, see [Generating and updating
>  * `dotnet-sdk` is useful in cases where you need to change what dotnet SDK is being used. You can also set this to the result of `dotnetSdkPackages.combinePackages`, if the project uses multiple SDKs to build.
>  * `dotnet-runtime` is useful in cases where you need to change what dotnet runtime is being used. This can be either a regular dotnet runtime, or an aspnetcore.
>  * `testProjectFile` is useful in cases where the regular project file does not contain the unit tests. It gets restored and build, but not installed. You may need to regenerate your nuget lockfile after setting this. Note that if set, only tests from this project are executed.
> +* `testFilters` is used to disable running unit tests based on various [filters](https://docs.microsoft.com/en-us/dotnet/core/tools/dotnet-test#filter-option-details). This gets passed as: `dotnet test --filter "{}"`, with each filter being concatenated using `"&"`.

I've also added a link to upstream docs here. Hopefully that's ok in the nixpkgs ref manual?

(Apologies @GGG-KILLER for making your review stale)
