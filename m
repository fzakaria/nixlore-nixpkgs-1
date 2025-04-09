From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV: does not check for userscripts from `/etc/mpv/scripts/`
Date: Wed, 09 Apr 2025 23:19:04 +0000
Message-ID: <397333.c2791177551@nixpkgs.nixlore.dev>
In-Reply-To: <397333@nixpkgs.nixlore.dev>
References: <397333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397333#issuecomment-2791177551
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at how Arch does it, they don't set `prefix` in a a way that mentions `$pkgdir`,they just set it to `/usr`:
>
> https://gitlab.archlinux.org/archlinux/packaging/packages/meson/-/blob/main/arch-meson?ref_type=heads#L5
> 
> In fact they put `$pkgdir` in `destdir` instead:
> 
> https://gitlab.archlinux.org/archlinux/packaging/packages/mpv/-/blob/main/PKGBUILD?ref_type=heads#L72
> 
> I'll look into that approach.

Yes, the prefix is the runtime prefix. In nixpkgs there's no difference between the runtime prefix (/usr on Arch) and the install destination ($pkgdir/usr on Arch or whatever). Arch has to do it because pkgbuilds don't directly install into /, this isn't the case for nixpkgs since $out is also the path the files are run from.

You can't fix this without patching the mpv source code as @AndersonTorres said. For the global scope (MPV_CONFDIR), mpv has to first check for files in /etc -- and likely fall back to $out/etc for the encoding-profiles.conf it comes with.

> By the way, [@2xsaiko](https://github.com/2xsaiko) how do you test if mpv is looking in the correct dir?

strace mpv, search for encoding-profiles.conf
