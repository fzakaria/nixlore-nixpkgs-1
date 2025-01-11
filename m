From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: move shellcheck validation to passthru.tests.shellcheck
Date: Sat, 11 Jan 2025 10:43:30 +0000
Message-ID: <372722.rc1911962730@nixpkgs.nixlore.dev>
In-Reply-To: <372722.rc1911537032@nixpkgs.nixlore.dev>
References: <372722@nixpkgs.nixlore.dev> <372722.rc1911537032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372722#discussion_r1911962730
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-option/package.nix b/pkgs/by-name/ni/nixos-option/package.nix
> @@ -8,9 +8,14 @@
> [...]
> +  stdenv,
>    stdenvNoCC,
>  }:
> -
> +let
> +  shellcheckSupported =
> +    lib.meta.availableOn stdenv.buildPlatform shellcheck.compiler
> +    && (builtins.tryEval shellcheck.compiler.outPath).success;

Unfortunately this is the only way it works, see https://github.com/NixOS/nixpkgs/issues/231537#issuecomment-2525240292
