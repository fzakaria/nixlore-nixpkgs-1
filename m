From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vobcopy: 1.2.0 -> 1.2.1; change upstream
Date: Wed, 18 Jun 2025 15:59:03 +0000
Message-ID: <416156.rc2154984010@nixpkgs.nixlore.dev>
In-Reply-To: <416156.patch.decbd775ab53@nixpkgs.nixlore.dev>
References: <416156@nixpkgs.nixlore.dev> <416156.patch.decbd775ab53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416156#discussion_r2154984010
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

https://github.com/barak/vobcopy/blob/master/vobcopy.h#L167

https://github.com/barak/vobcopy/blob/cb560b3a67358f51d51ecc0e511f49f09f304a13/configure.ac#L36

They seem to have a workaround but it doesn't take effect
