From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waydroid: 1.4.1 -> 1.4.2
Date: Sun, 24 Dec 2023 15:46:32 +0000
Message-ID: <276409.rc1435847113@nixpkgs.nixlore.dev>
In-Reply-To: <276409.patch.c238335625e6@nixpkgs.nixlore.dev>
References: <276409@nixpkgs.nixlore.dev> <276409.patch.c238335625e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276409#discussion_r1435847113
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/waydroid/default.nix b/pkgs/os-specific/linux/waydroid/default.nix
> @@ -51,7 +51,7 @@ python3Packages.buildPythonApplication rec {
>    dontWrapGApps = true;
>  
>    installPhase = ''
> -    make install PREFIX=$out USE_SYSTEMD=0
> +    make install DESTDIR=$out PREFIX= USE_SYSTEMD=0

Are you sure this is correct? Typically DESTDIR doesn't modify the contents of a package to indicate its location in the filesystem. While PREFIX is supposed to set its absolute location, at times in the package's files.
