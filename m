From: "ErinvanderVeen" <ErinvanderVeen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clean: init at 3.1
Date: Thu, 27 Mar 2025 07:42:05 +0000
Message-ID: <393363.rc2015847251@nixpkgs.nixlore.dev>
In-Reply-To: <393363.patch.e9b6f129ae67@nixpkgs.nixlore.dev>
References: <393363@nixpkgs.nixlore.dev> <393363.patch.e9b6f129ae67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393363#discussion_r2015847251
X-GitHub-Login: ErinvanderVeen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clean/package.nix b/pkgs/by-name/cl/clean/package.nix
> @@ -1,50 +1,45 @@
> [...]
> -  preBuild = ''
> -    substituteInPlace Makefile --replace 'INSTALL_DIR = $(CURRENTDIR)' 'INSTALL_DIR = '$out
> -
> -    substituteInPlace src/tools/clm/clm.c --replace '/usr/bin/gcc' $(type -p gcc)
> -    substituteInPlace src/tools/clm/clm.c --replace '/usr/bin/as' $(type -p as)
> +  patches = [
> +    ./chroot-build-support-do-not-rebuild-equal-timestamps.patch
> +    ./declare-functions-explicityly-for-gcc14.patch

I think there is a typo in this filename, "explicitly".
