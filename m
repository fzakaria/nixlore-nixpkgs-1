From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeak: fix build with LLVM 16
Date: Sat, 18 Nov 2023 08:11:39 +0000
Message-ID: <268227.rc1398128596@nixpkgs.nixlore.dev>
In-Reply-To: <268227.patch.911e746520af@nixpkgs.nixlore.dev>
References: <268227@nixpkgs.nixlore.dev> <268227.patch.911e746520af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268227#discussion_r1398128596
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17287,7 +17287,9 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) SystemConfiguration CoreFoundation Security;
>    };
>  
> -  squeak = callPackage ../development/compilers/squeak { };
> +  squeak = callPackage ../development/compilers/squeak {
> +    stdenv = clangStdenv;

Does this need to be `clangStdenv` other than for testing?
