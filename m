From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlmi-auth: improve the derivation
Date: Sat, 03 Feb 2024 08:08:23 +0000
Message-ID: <285827.rc1477012352@nixpkgs.nixlore.dev>
In-Reply-To: <285827.patch.52d2e90d4593@nixpkgs.nixlore.dev>
References: <285827@nixpkgs.nixlore.dev> <285827.patch.52d2e90d4593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285827#discussion_r1477012352
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlmi-auth/package.nix b/pkgs/by-name/tl/tlmi-auth/package.nix
> @@ -6,17 +6,14 @@
>  , ninja
>  , openssl
>  }:
> -let
> -  name = "tlmi-auth";
> +
> +stdenv.mkDerivation rec {

Can you remove the `rec` antipattern here and instead either move the version into a `let ... in` clause or use use `mkDerivation (finalAttrs: { ... })`?
