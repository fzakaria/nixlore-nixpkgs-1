From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Sun, 03 Nov 2024 23:29:38 +0000
Message-ID: <306767.rc1827091928@nixpkgs.nixlore.dev>
In-Reply-To: <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r1827091928
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  fetchFromGitHub,
> +  stdenv_32bit,
> +
> +  pkgsi686Linux, # SDL2 and zlib
> +
> +  pkg-config,
> +  python3,
> +}:

```suggestion
{
  lib,
  stdenv_32bit,
  fetchFromGitHub,
  pkgsi686Linux, # SDL2 and zlib
  pkg-config,
  python3Packages,
  
  romID ? "ntsc-final",
}:
```
Nit: inputs meant to be overridable are usually at the bottom. The first three are generally `lib`, followed by `stdenv`, followed by the fetcher.
