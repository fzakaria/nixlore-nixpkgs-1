From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 14:24:44 +0000
Message-ID: <339953.rc1747213433@nixpkgs.nixlore.dev>
In-Reply-To: <339953.rc1747134696@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.rc1747134696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747213433
X-GitHub-Login: corngood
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

For `buildDotnetModules` I agree.  I probably wouldn't have prefixed them.

For hooks like `dotnet-sdk-setup-hook` I'm trying to be careful about collisions, because I want that stuff to work well in a mixed build environment.  Ideally I'd like it to be as easy to build a dotnet project with `stdenv[NoCC]` as with `buildDotnetModule`.
