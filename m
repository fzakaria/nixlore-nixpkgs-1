From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdrm: xf86drm.h refers to the wrong drm.h
Date: Sun, 22 Dec 2024 10:02:10 +0000
Message-ID: <348171.c2558400449@nixpkgs.nixlore.dev>
In-Reply-To: <348171@nixpkgs.nixlore.dev>
References: <348171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348171#issuecomment-2558400449
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glancing at `pkg-config` entries the header paths are present in `--cflags` entries:
```
$ nix-shell -p libdrm -p pkg-config

$$ pkg-config --cflags libdrm
-I/nix/store/dxw3gizkkrilaljnpyqyb2bk09rd33ha-libdrm-2.4.123-dev/include -I/nix/store/dxw3gizkkrilaljnpyqyb2bk09rd33ha-libdrm-2.4.123-dev/include/libdrm
```
Note the `-I...-libdrm-2.4.123-dev/include/libdrm`.

Looking at non-`NixOS` `libdrm` does the same on Gentoo:
```
$ pkg-config --cflags libdrm
-I/usr/include/libdrm
```
Thus both `<drm.h>` and `<libdrm/drm.h>` should work as long as you use `pkg-config`-provided values. I would say `xorgdrp` should use that. I think it even tries to do it in https://github.com/neutrinolabs/xorgxrdp/blob/devel/xrdpdev/Makefile.am#L8, but `LIBDRM_CFLAGS` does probably not get propagated for some reason.

If you think `pkg-config` entries are incorrect I suggest sorting it in `libdrm` upstream.

Can you post a `.nix` file and the `build.log` that illustrates the build failure? I wonder if missing `pkg-config` caused it to propagate empty values here.
