From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Wed, 04 Dec 2024 19:49:15 +0000
Message-ID: <361563.rc1870191814@nixpkgs.nixlore.dev>
In-Reply-To: <361563.patch.3fdc09ce334a@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.patch.3fdc09ce334a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1870191814
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -17,6 +17,7 @@ let
>      finalAttrs:
>      {
>        enableParallelBuilding ? true,
> +      strictDeps ? true,

Sorry for my lack of knowledge, I tried looking at the source for `mkDerivation` but I couldn't understand what this flag does, and #353937 hasn't been done to document what it does.

Also, won't this break out-of-tree packages using `buildDotnetModule`? We should probably document this breaking change.
