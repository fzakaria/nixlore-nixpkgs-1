From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Thu, 12 Sep 2024 08:34:27 +0000
Message-ID: <341087.rc1756400124@nixpkgs.nixlore.dev>
In-Reply-To: <341087.patch.da83922fdd04@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev> <341087.patch.da83922fdd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#discussion_r1756400124
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -1,63 +1,100 @@
> [...]
> -, nasm
> +  fetchurl,
> +  lib,
> +  llvmPackages,
> +  mtools,
> +  nasm,
> +  stdenv,
> +  allVariants ? false,

nit
```suggestion
  # The following options map to configure flags.
  allVariants ? false,
```

I personally prefer to split Nix derivation inputs into:
- Nix library helpers
- (Native) Build Inputs
- Other configure flags and options
