From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_13: init
Date: Fri, 07 Jun 2024 01:30:43 +0000
Message-ID: <317861.rc1630504666@nixpkgs.nixlore.dev>
In-Reply-To: <317861.rc1630503762@nixpkgs.nixlore.dev>
References: <317861@nixpkgs.nixlore.dev> <317861.rc1630503762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317861#discussion_r1630504666
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25038,7 +25038,11 @@ with pkgs;
> [...]
>      llvmPackages = llvmPackages_17;
>    };
> -  zig = zig_0_12;
> +  # requires a newer Apple SDK
> +  zig_0_13 = darwin.apple_sdk_11_0.callPackage ../development/compilers/zig/0.13 {
> +    llvmPackages = llvmPackages_18;
> +  };
> +  zig = zig_0_13;

Done
