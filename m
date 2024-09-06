From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 20:07:16 +0000
Message-ID: <339953.rc1747659320@nixpkgs.nixlore.dev>
In-Reply-To: <339953.rc1747134696@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.rc1747134696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747659320
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -114,23 +111,35 @@ let
> [...]
> +      "runtimeId"
> +      "disabledTests"
> +      "testProjectFile"
> +      "buildType"
> +      "selfContainedBuild"
> +      "useDotnet"
> +      "useAppHost"
> +    ]

> For hooks like `dotnet-sdk-setup-hook` I'm trying to be careful about collisions, because I want that stuff to work well in a mixed build environment.

Makes sense. :+1: 

> This is a breaking change unfortunately. `roslyn-ls` for example, was using `$projectFile`, and needed to be changed to `$dotnetProjectFiles`.

From my perspective, we have the verbose/prefixed names for anything handled by the dotnet hook, since that hook may be used with arbitrary stdenv derivations and therefore should avoid potential name collisions.

The arguments used by `buildDotnetModule` could therefore almost be thought of as aliases, since the verbosity is redundant in that context.

Looking at it from this perspective, I don't think it is such a bad thing for `buildDotnetModule` to pass all its arguments to stdenv.

On reflection I think this is the least surprising behaviour, even if it does feel a little messy _internally_; an end user (packager) would likely expect _any_ argument they've passed to a builder function to be also made available in stdenv.

> Ideally I'd like it to be as easy to build a dotnet project with `stdenv[NoCC]` as with `buildDotnetModule`.

That sounds great!
