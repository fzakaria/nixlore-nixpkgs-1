From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Sat, 17 May 2025 13:17:00 +0000
Message-ID: <402198.rc2094121029@nixpkgs.nixlore.dev>
In-Reply-To: <402198.rc2086281167@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.rc2086281167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2094121029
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

I think it was to get around the warnings and #321667
