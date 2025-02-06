From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: fix darwin SDK lookup
Date: Thu, 06 Feb 2025 14:24:23 +0000
Message-ID: <376427.rc1944817624@nixpkgs.nixlore.dev>
In-Reply-To: <376427.rc1944247671@nixpkgs.nixlore.dev>
References: <376427@nixpkgs.nixlore.dev> <376427.rc1944247671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376427#discussion_r1944817624
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -92,16 +98,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        substituteInPlace lib/std/zig/system/NativeTargetInfo.zig \
> -          --replace-fail "/usr/bin/env" "${coreutils}/bin/env"
> -      '';
> +    (
> +      if lib.versionAtLeast finalAttrs.version "0.12" then
> +        ''
> +          substituteInPlace lib/std/zig/system.zig \
> +            --replace-fail "/usr/bin/env" "${coreutils}/bin/env"

Addressed in 1d6e9f6cf0f59614e9c5577b3eaf6588d830b178
