From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: fix out-of-tree module builds on Linux 6.13
Date: Thu, 23 Jan 2025 11:49:01 +0000
Message-ID: <376078.rc1926852508@nixpkgs.nixlore.dev>
In-Reply-To: <376078.patch.c805021f3a95@nixpkgs.nixlore.dev>
References: <376078@nixpkgs.nixlore.dev> <376078.patch.c805021f3a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376078#discussion_r1926852508
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -444,5 +435,27 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.linux-kernel kernelPat
>    ] ++ (stdenv.hostPlatform.linux-kernel.makeFlags or [])
>      ++ extraMakeFlags;
>  
> -  karch = stdenv.hostPlatform.linuxArch;
> -} // (optionalAttrs (pos != null) { inherit pos; })))
> +  finalKernel = stdenv.mkDerivation (
> +    builtins.foldl' lib.recursiveUpdate {} [

Why change to a recursive update?
