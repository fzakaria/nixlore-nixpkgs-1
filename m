From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlplusplus: add header-only option and alias for toml++
Date: Sun, 28 Sep 2025 08:24:07 +0000
Message-ID: <396842.rc2385000285@nixpkgs.nixlore.dev>
In-Reply-To: <396842.patch.a0cf1b30dd82@nixpkgs.nixlore.dev>
References: <396842@nixpkgs.nixlore.dev> <396842.patch.a0cf1b30dd82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396842#discussion_r2385000285
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
> @@ -44,10 +47,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      [        
> +        "-Dcompile_library=false"
> +      ]
> +    else
> +      [
> +        "-Dbuild_tests=${lib.boolToString finalAttrs.finalPackage.doCheck}"
> +        "-Dbuild_examples=true"
> +      ];

```suggestion
  mesonFlags = [
    (lib.mesonBool "build_tests" (!enableHeaderOnly && finalAttrs.finalPackage.doCheck))
    (lib.mesonBool "compile_library" (!enableHeaderOnly))
    (lib.mesonBool "build_examples" (!enableHeaderOnly))
  ];
```
