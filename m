From: "luizirber" <luizirber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: 4.8.4 -> 4.8.11
Date: Tue, 09 Jul 2024 02:01:25 +0000
Message-ID: <298393.rc1669540872@nixpkgs.nixlore.dev>
In-Reply-To: <298393.rc1542169076@nixpkgs.nixlore.dev>
References: <298393@nixpkgs.nixlore.dev> <298393.rc1542169076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298393#discussion_r1669540872
X-GitHub-Login: luizirber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sourmash/default.nix b/pkgs/development/python-modules/sourmash/default.nix
> @@ -20,24 +21,29 @@
> [...]
>      inherit src;
>      name = "${pname}-${version}";
> -    hash = "sha256-HisWvJgx15OfYoMzzqYm1JyY1/jmGXBSZZmuNaKTDjI=";
> +    hash = "sha256-MY6KrXmFAlL3RK7BFNQrte4XiNdLisSkVh035MfTy+A=";
>    };
>  
> +  preConfigure = lib.optionalString stdenv.isDarwin ''
> +    export MACOSX_DEPLOYMENT_TARGET=10.14

I moved this up to `pkgs/top-level/python-packages.nix`, and used the `overrideSDK` method to declare the min version:
```nix
  sourmash = callPackage ../development/python-modules/sourmash {
    stdenv = if pkgs.stdenv.isDarwin then pkgs.overrideSDK pkgs.stdenv {
      darwinMinVersion = "10.14";
    } else pkgs.stdenv;
  };
```

Hopefully this is better and less prone to errors in the future
