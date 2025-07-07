From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Mon, 07 Jul 2025 14:56:02 +0000
Message-ID: <402198.rc2190335642@nixpkgs.nixlore.dev>
In-Reply-To: <402198.patch.a15599036134@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.patch.a15599036134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2190335642
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/meta.nix b/pkgs/development/compilers/gcc/common/meta.nix
> @@ -8,6 +12,10 @@ let
>      teams
>      versionOlder
>      ;
> +
> +  targetPrefix = lib.optionalString (
> +    !lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform
> +  ) "${stdenv.targetPlatform.config}-";

Given this is duplicated from common/configure-flags.nix, perhaps it would be better to move it into default.nix and then pass it into both common files where it's used?
