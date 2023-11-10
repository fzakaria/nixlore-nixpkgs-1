From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libuv: 1.46.0 -> 1.47.0
Date: Fri, 10 Nov 2023 10:53:33 +0000
Message-ID: <265974.rc1389243488@nixpkgs.nixlore.dev>
In-Reply-To: <265974.rc1387178638@nixpkgs.nixlore.dev>
References: <265974@nixpkgs.nixlore.dev> <265974.rc1387178638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265974#discussion_r1389243488
X-GitHub-Login: marsam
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

yes, it shouldn't affect the Linux builds
