From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] build-support/php: refactor build scripts
Date: Tue, 04 Mar 2025 22:15:46 +0000
Message-ID: <386757.rc1980321083@nixpkgs.nixlore.dev>
In-Reply-To: <386757.rc1980319271@nixpkgs.nixlore.dev>
References: <386757@nixpkgs.nixlore.dev> <386757.rc1980319271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386757#discussion_r1980321083
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/build-composer-vendor.nix b/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
> @@ -8,33 +8,38 @@ let
> [...]
> +      composerStrictValidation ? finalAttrs.composerStrictValidation or true,
>        buildInputs ? [ ],
>        nativeBuildInputs ? [ ],
>        dontPatchShebangs ? true,
>        strictDeps ? true,
>        doCheck ? true,
>        doInstallCheck ? false,
> +      dontCheckForBrokenSymlinks ? finalAttrs.dontCheckForBrokenSymlinks or true,

Actually, broken symlinks are something that might be something we can have since we use composer with `--no-dev` by default. This is why I disable it by default.
