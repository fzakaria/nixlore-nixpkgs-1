From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sat, 27 Jul 2024 07:45:43 +0000
Message-ID: <330303.rc1693915743@nixpkgs.nixlore.dev>
In-Reply-To: <330303.patch.19c568f3871f@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.patch.19c568f3871f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1693915743
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
> @@ -33,19 +35,19 @@ let
> [...]
> -    hash = "sha256-8Ehpk0TjE4itQ7D9Nx74plYwABVufuYmxfxyuSqak1c=";
> +    repo = "imhex";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-6QpmFkSMQpGlEzo7BHZn20c+q8CTDUB4yO87wMU5JT4=";
>    };
>  
> -  nativeBuildInputs = [ cmake llvm python3 perl pkg-config rsync ];
> +  nativeBuildInputs = [ cmake llvmPackages.llvm python3 perl pkg-config ];

It is possible to skip CMake's `fixup_bundle` and manually fixup the library paths (see suggestions on the `postInstall` phase below).
```suggestion
  postPatch = lib.optionalString stdenv.isDarwin ''
    substituteInPlace cmake/modules/PostprocessBundle.cmake \
      --replace-fail "fixup_bundle" "#fixup_bundle"
  '';

  nativeBuildInputs = [ cmake llvmPackages.llvm python3 perl pkg-config ];
```
