From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xf86-video-nouveau: unpin and update to fix missing function
Date: Fri, 27 Dec 2024 08:06:22 +0000
Message-ID: <368476.rc1898345371@nixpkgs.nixlore.dev>
In-Reply-To: <368476.patch.a388e84cba2e@nixpkgs.nixlore.dev>
References: <368476@nixpkgs.nixlore.dev> <368476.patch.a388e84cba2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368476#discussion_r1898345371
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -3138,11 +3138,11 @@ self: with self; {
> [...]
> -    version = "3ee7cbca8f9144a3bb5be7f71ce70558f548d268";
> +    version = "1.0.18";
>      builder = ./builder.sh;
>      src = fetchurl {
> -      url = "https://gitlab.freedesktop.org/xorg/driver/xf86-video-nouveau/-/archive/3ee7cbca8f9144a3bb5be7f71ce70558f548d268/xf86-video-nouveau-3ee7cbca8f9144a3bb5be7f71ce70558f548d268.tar.bz2";
> -      sha256 = "0rhs3z274jdzd82pcsl25xn8hmw6i4cxs2kwfnphpfhxbbkiq7wl";
> +      url = "mirror://xorg/individual/driver/xf86-video-nouveau-1.0.18.tar.xz";
> +      sha256 = "1z9bqfr81w2ahq2vyphgjbl0ffxndrpxb4mqqly76srjcj7d6ap8";

you need to update `tarballs.list` to remove the pin and replace it with `mirror://xorg/individual/driver/xf86-video-nouveau-0.0.0.tar.xz` or something. then run the `./update.py` in the same directory.  I guess from there you can just cherry pick the changes you want but should be 2 files modified as if `tarballs.list` still contains the pin `default.nix` will just revert to it the next time the script is run.
