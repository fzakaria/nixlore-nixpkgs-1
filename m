From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Fri, 12 Sep 2025 02:28:35 +0000
Message-ID: <375330.rc2342788427@nixpkgs.nixlore.dev>
In-Reply-To: <375330.patch.73e6b0204e93@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev> <375330.patch.73e6b0204e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#discussion_r2342788427
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -385,6 +385,10 @@ let
>            "x86_64-linux"
>            "aarch64-linux"
>          ];
> +        pkgsLLVMLibc.stdenv = [

Does this even work, they don't seem to eval?
