From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic-term: refactor
Date: Fri, 07 Mar 2025 05:53:07 +0000
Message-ID: <387686.rc1984492115@nixpkgs.nixlore.dev>
In-Reply-To: <387686.rc1984463587@nixpkgs.nixlore.dev>
References: <387686@nixpkgs.nixlore.dev> <387686.rc1984463587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387686#discussion_r1984492115
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
> @@ -33,31 +28,25 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  env.VERGEN_GIT_SHA = src.rev;
> -
> -  postPatch = ''
> -    substituteInPlace justfile --replace-fail '#!/usr/bin/env' "#!$(command -v env)"
> -  '';
> +  env = {
> +    VERGEN_GIT_COMMIT_DATE = "2025-02-21";
> +    VERGEN_GIT_SHA = finalAttrs.src.tag;

Ah, If I understand correctly it will not be required by in the future? Could the setup hook read the `$SOURCE_DATE_EPOCH`?
