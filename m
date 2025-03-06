From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Thu, 06 Mar 2025 20:07:25 +0000
Message-ID: <367695.rc1983984375@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc1976208469@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc1976208469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1983984375
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/miopen/default.nix b/pkgs/development/rocm-modules/6/miopen/default.nix
> @@ -122,11 +136,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        hash = "sha256-ST4snUcTmmSI1Ogx815KEX9GdMnmubsavDzXCGJkiKs=";
>      })
> -    (fetchpatch {
> -      name = "Extend-MIOpen-ISA-compatibility.patch";
> -      url = "https://github.com/GZGavinZhao/MIOpen/commit/416088b534618bd669a765afce59cfc7197064c1.patch";
> -      hash = "sha256-OwONCA68y8s2GqtQj+OtotXwUXQ5jM8tpeM92iaD4MU=";
> -    })
> +    # (fetchpatch {

Related: arch compat patches might not be correct, gfx1031 MIOpen kernels can crash on gfx1030 according to https://github.com/ROCm/MIOpen/issues/3540
