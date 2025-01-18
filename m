From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sat, 18 Jan 2025 09:15:42 +0000
Message-ID: <369259.rc1921027392@nixpkgs.nixlore.dev>
In-Reply-To: <369259.rc1920026290@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.rc1920026290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1921027392
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    owner = "Open-Wine-Components";
> +    repo = "umu-launcher";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-TOsVK6o2V8D7CLzVOkLs8AClrZmlVQTfeii32ZIQCu4=";
> +  };
> +
> +  patches = [
> +    ./makefile-installer-prefix.patch

Reading up a little on `prefix` and `destdir`, my interpretation is:
- `prefix` is where the package will be installed and ran from. On a FHS system this might be `/usr` or `/usr/local`, for us this is `$out`
- `DESTDIR` should be where the files are installed to (e.g. a chroot, temp build dir, archive root, etc). This is a packaging detail.
- The actual path where make writes files should be `DESTDIR/prefix/files`
- The actual path where the app is run from should be `prefix/files`

Are we patching this because the upstream package is mishandling DESTDIR/prefix, perhaps treating DESTDIR as if it is a prefix?

> Because it doesn't work otherwise, simple as

I don't think that adds much clarity.

> HACK: I didn't look too far into the Python installer, but I couldn't find a way to get a proper output directory structure without a patch

This does at least draw attention to the issue and clarify that we're unsure of the best approach, thanks for adding the comments :slightly_smiling_face:
