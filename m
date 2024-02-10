From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] health: fix build on darwin
Date: Sat, 10 Feb 2024 01:13:48 +0000
Message-ID: <287621.rc1484921744@nixpkgs.nixlore.dev>
In-Reply-To: <287621.patch.16c7c1a4d895@nixpkgs.nixlore.dev>
References: <287621@nixpkgs.nixlore.dev> <287621.patch.16c7c1a4d895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287621#discussion_r1484921744
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/health/default.nix b/pkgs/applications/misc/health/default.nix
> @@ -53,6 +53,10 @@ stdenv.mkDerivation rec {
>      darwin.apple_sdk.frameworks.Foundation
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.cc.isClang [
> +    "-Wno-error=incompatible-function-pointer-types"

I've dealt with this problem before in another pr, so lgtm.
