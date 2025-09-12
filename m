From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Fri, 12 Sep 2025 02:29:54 +0000
Message-ID: <375330.rc2342789678@nixpkgs.nixlore.dev>
In-Reply-To: <375330.rc2342788427@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev> <375330.rc2342788427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#discussion_r2342789678
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -385,6 +385,10 @@ let
>            "x86_64-linux"
>            "aarch64-linux"
>          ];
> +        pkgsLLVMLibc.stdenv = [

Last time I touched this, I remember it eval'ing.
