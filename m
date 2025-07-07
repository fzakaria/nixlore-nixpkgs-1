From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Mon, 07 Jul 2025 14:04:06 +0000
Message-ID: <402198.rc2190215566@nixpkgs.nixlore.dev>
In-Reply-To: <402198.rc2086281167@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.rc2086281167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2190215566
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-flags.nix b/pkgs/os-specific/linux/kernel/common-flags.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildPackages,
> +  extraMakeFlags ? [ ],
> +}:
> +# Absolute paths for compilers avoid any PATH-clobbering issues.
> +[
> +  "CC=${
> +    if stdenv.cc.isClang then
> +      lib.getExe' stdenv.cc.cc "clang"

I'm not sure because at least for me, I want to use LLVM's linker. If we make it unconditional then I'd be forced to use GNU's linker. We set it to work around a problem with the linker wrapper. Would just using the unwrapped linker be fine?
