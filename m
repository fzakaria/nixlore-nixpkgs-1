From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Thu, 03 Oct 2024 11:49:48 +0000
Message-ID: <344665.rc1786087811@nixpkgs.nixlore.dev>
In-Reply-To: <344665.rc1785281820@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev> <344665.rc1785281820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#discussion_r1786087811
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -429,7 +429,13 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.linux-kernel kernelPat
>    makeFlags = [
>      "O=$(buildRoot)"
>      "CC=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
> -    "LD=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}ld"
> +    "LD=${if stdenv.cc.bintools.isLLVM

Good point. Done.
