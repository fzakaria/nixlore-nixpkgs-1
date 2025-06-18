From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vobcopy: 1.2.0 -> 1.2.1; change upstream
Date: Wed, 18 Jun 2025 16:08:44 +0000
Message-ID: <416156.rc2155003927@nixpkgs.nixlore.dev>
In-Reply-To: <416156.rc2154984010@nixpkgs.nixlore.dev>
References: <416156@nixpkgs.nixlore.dev> <416156.rc2154984010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416156#discussion_r2155003927
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vobcopy/package.nix b/pkgs/by-name/vo/vobcopy/package.nix
> @@ -1,34 +1,41 @@
> [...]
>      description = "Copies DVD .vob files to harddisk, decrypting them on the way";
> -    homepage = "http://vobcopy.org/projects/c/c.shtml";
> +    homepage = "https://github.com/barak/vobcopy";
>      license = lib.licenses.gpl2Plus;
> +    # Darwin and Linux are both supported in principle...
>      platforms = lib.platforms.all;
> +    # But https://github.com/barak/vobcopy/issues/14 (which has a patch)
> +    # and "error: call to undeclared function 'fdatasync'" (no patch)

So you can patch the first place and add `defined(__APPLE__)` condition there, or find some intermediate variables in generated configure file and set their values in `configureFlags`
