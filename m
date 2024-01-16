From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproc: fix build, add upstream patches for gcc-13
Date: Tue, 16 Jan 2024 20:42:33 +0000
Message-ID: <281163.rc1454007245@nixpkgs.nixlore.dev>
In-Reply-To: <281163.patch.8cfd22b876c5@nixpkgs.nixlore.dev>
References: <281163@nixpkgs.nixlore.dev> <281163.patch.8cfd22b876c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281163#discussion_r1454007245
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/reproc/default.nix b/pkgs/development/libraries/reproc/default.nix
> @@ -12,6 +12,19 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://github.com/DaanDeMeyer/reproc/commit/0b23d88894ccedde04537fa23ea55cb2f8365342.patch";
> +      sha256 = "sha256-QyC0UcKAWCKSvSvyZTLI2eF/TuuqbGGH6cOQrS2DiCE=";
> +    })
> +    (fetchpatch{
> +      name = "gcc-13-1";
> +      url = "https://github.com/DaanDeMeyer/reproc/commit/9f399675b821e175f85ac3ee6e3fd2e6056573eb.patch";
> +      sha256 = "sha256-h/gnDFPWPpUFkys10YXjjEPibgRT1atHSVwbO0kId+U=";
> +    })

```suggestion
    # following two patches fix GCC 13 build
    (fetchpatch {
      name = "reproc-gcc-13-1.patch";
      url = "https://github.com/DaanDeMeyer/reproc/commit/0b23d88894ccedde04537fa23ea55cb2f8365342.patch";
      hash = "sha256-QyC0UcKAWCKSvSvyZTLI2eF/TuuqbGGH6cOQrS2DiCE=";
    })
    (fetchpatch {
      name = "reproc-gcc-13-2.patch";
      url = "https://github.com/DaanDeMeyer/reproc/commit/9f399675b821e175f85ac3ee6e3fd2e6056573eb.patch";
      hash = "sha256-h/gnDFPWPpUFkys10YXjjEPibgRT1atHSVwbO0kId+U=";
    })
```

Can you make sure the patch files have a better derivation name in the nix store (that ideally includes "reproc") and continue to end in `.patch`?

Otherwise this PR looks great, thank you!
