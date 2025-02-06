From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: fix darwin SDK lookup
Date: Thu, 06 Feb 2025 07:45:22 +0000
Message-ID: <376427.rc1944247671@nixpkgs.nixlore.dev>
In-Reply-To: <376427.patch.90cf03cc56b0@nixpkgs.nixlore.dev>
References: <376427@nixpkgs.nixlore.dev> <376427.patch.90cf03cc56b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376427#discussion_r1944247671
X-GitHub-Login: drupol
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

```suggestion
            --replace-fail "/usr/bin/env" "${lib.getExe' coreutils "env"}"
```
