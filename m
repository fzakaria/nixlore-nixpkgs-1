From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.dtc: fix build
Date: Sun, 27 Oct 2024 05:55:29 +0000
Message-ID: <349201.rc1817988280@nixpkgs.nixlore.dev>
In-Reply-To: <349201.patch.b363747ac6d7@nixpkgs.nixlore.dev>
References: <349201@nixpkgs.nixlore.dev> <349201.patch.b363747ac6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349201#discussion_r1817988280
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -22,6 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # https://github.com/dgibson/dtc/pull/141
> +      url = "https://github.com/dgibson/dtc/commit/56a7d0cb3be5f2f7604bc42299e24d13a39c72d8.patch";
> +      hash = "sha256-LBbG/0c5HCaX6eU1gGz8BC5ZxeqeI9PW4PzpUxwYQJE=";
> +    })

```suggestion
    (fetchpatch2 {
      # https://github.com/dgibson/dtc/pull/141
      url = "https://github.com/dgibson/dtc/commit/56a7d0cb3be5f2f7604bc42299e24d13a39c72d8.patch";
      hash = "sha256-GmAyk/K2OolH/Z8SsgwCcq3/GOlFuSpnVPr7jsy8Cs0=";
    })
```

`fetchpatch2` uses the updated version of patchutils, while `fetchpatch` uses patchutils 0.3.3 for hash compatibility.
