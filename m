From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xgrammar: add aarch64-darwin support
Date: Wed, 16 Jul 2025 17:40:13 +0000
Message-ID: <424179.rc2211089459@nixpkgs.nixlore.dev>
In-Reply-To: <424179.patch.b4d12025741c@nixpkgs.nixlore.dev>
References: <424179@nixpkgs.nixlore.dev> <424179.patch.b4d12025741c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424179#discussion_r2211089459
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
> @@ -56,19 +56,20 @@ buildPythonPackage rec {
> [...]
> -    # xgrammar hardcodes -flto=auto while using static linking, which can cause linker errors without this additional flag.
> -    "-ffat-lto-objects"
> -  ];
> +  NIX_CFLAGS_COMPILE = toString (
> +    lib.optional (!stdenv.cc.isClang)
> +      # xgrammar hardcodes -flto=auto while using static linking, which can cause linker errors without this additional flag.
> +      "-ffat-lto-objects"
> +  );

```suggestion
  NIX_CFLAGS_COMPILE = lib.optionals (!stdenv.hostPlatform.isDarwin) [
    # xgrammar hardcodes -flto=auto while using static linking, which can cause linker errors without this additional flag.
    "-ffat-lto-objects"
  ];
```
