From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm: Drop dependency on target through libbfd
Date: Thu, 14 Nov 2024 19:47:41 +0000
Message-ID: <355532.rc1842805241@nixpkgs.nixlore.dev>
In-Reply-To: <355532.patch.7903d0b711ec@nixpkgs.nixlore.dev>
References: <355532@nixpkgs.nixlore.dev> <355532.patch.7903d0b711ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355532#discussion_r1842805241
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -13,6 +13,7 @@ in
>  , noSysDirs
>  , perl
>  , zlib
> +, runCommandNoCC

This needs to be `runCommand`; `runCommandNoCC` is an alias to it that cannot be used in Nixpkgs.
