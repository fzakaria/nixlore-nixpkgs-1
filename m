From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: move shellcheck validation to passthru.tests.shellcheck
Date: Fri, 10 Jan 2025 22:13:28 +0000
Message-ID: <372722.rc1911537032@nixpkgs.nixlore.dev>
In-Reply-To: <372722.patch.7f3a5d09f6f8@nixpkgs.nixlore.dev>
References: <372722@nixpkgs.nixlore.dev> <372722.patch.7f3a5d09f6f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372722#discussion_r1911537032
X-GitHub-Login: lf-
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

tryEval is evil, can we consider not doing this if possible? e.g. ensuring that the ghc/shellcheck is marked unavailable as appropriate?
