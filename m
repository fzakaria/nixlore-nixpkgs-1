From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux/common-config: Adjust some options unavailable on i686
Date: Tue, 18 Mar 2025 05:22:07 +0000
Message-ID: <384588.rc2000227997@nixpkgs.nixlore.dev>
In-Reply-To: <384588.rc1990399850@nixpkgs.nixlore.dev>
References: <384588@nixpkgs.nixlore.dev> <384588.rc1990399850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384588#discussion_r2000227997
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -43,14 +43,22 @@ let
> [...]
> -  kernelSupportsRust = lib.versionAtLeast version "6.7";
> +  kernelSupportsRust = (
> +    lib.versionAtLeast version "6.12"
> +    && (
> +      stdenv.hostPlatform.isx86_64
> +      || stdenv.hostPlatform.isLoongArch64
> +      || stdenv.hostPlatform.isAarch64
> +      || (stdenv.hostPlatform.isRiscV64 && !stdenv.cc.isGNU)

I was more thinking of https://web.git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Documentation/rust/arch-support.rst really.
