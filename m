From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libuv: 1.46.0 -> 1.47.0
Date: Wed, 08 Nov 2023 20:43:30 +0000
Message-ID: <265974.rc1387178638@nixpkgs.nixlore.dev>
In-Reply-To: <265974.patch.a7e4d18a0549@nixpkgs.nixlore.dev>
References: <265974@nixpkgs.nixlore.dev> <265974.patch.a7e4d18a0549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265974#discussion_r1387178638
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23642,9 +23642,7 @@ with pkgs;
>      else if stdenv.hostPlatform.system == "riscv32-linux" then llvmPackages_14.libunwind
>      else callPackage ../development/libraries/libunwind { };
>  
> -  libuv = callPackage ../development/libraries/libuv {
> -    inherit (darwin.apple_sdk.frameworks) ApplicationServices CoreServices;
> -  };
> +  libuv = darwin.apple_sdk_11_0.callPackage ../development/libraries/libuv { };

this doesn't affect linux builds I suppose ?
