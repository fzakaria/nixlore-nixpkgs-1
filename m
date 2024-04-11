From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: 1.4.1 -> 1.5.2
Date: Thu, 11 Apr 2024 23:56:32 +0000
Message-ID: <303308.rc1561865613@nixpkgs.nixlore.dev>
In-Reply-To: <303308.patch.4d17d84209da@nixpkgs.nixlore.dev>
References: <303308@nixpkgs.nixlore.dev> <303308.patch.4d17d84209da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303308#discussion_r1561865613
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -21,67 +19,66 @@ let
> [...]
> -    rev = "37a2efb0b925df632299ef07dc78c0af5f6b4756";
> -    sha256 = "sha256-+o4ZTVqh4MDZES9m7mkfkMRlRDMBytDBuA0QIlnp73U=";
> +    rev = "d6c6a069a5041a3e89594c447ced3f15d77618b8";
> +    sha256 = "sha256-ttRJLfaGHzhS4jd8db7BNPWROCti3ZxuRouqsL/M5ew=";
> +  };
> +
> +  # breaks without this version
> +  SDL_audiolib = fetchurl {

what about [this](https://github.com/NixOS/nixpkgs/commit/996bc09ba86b7d421bd93263edcd31b3f3ab0d71) instead

why? if any dependency of `devilutionx` changes then we need to recompile `SDL_audiolib` too... not a huge saving, but a saving nonetheless
