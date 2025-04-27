From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libXft: 2.3.8 -> 2.3.9
Date: Sun, 27 Apr 2025 14:56:55 +0000
Message-ID: <401635.c2833498357@nixpkgs.nixlore.dev>
In-Reply-To: <401635@nixpkgs.nixlore.dev>
References: <401635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401635#issuecomment-2833498357
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can switch to meson build: https://gitlab.freedesktop.org/xorg/lib/libxft/-/compare/libXft-2.3.8...libXft-2.3.9

I tried to add `meson` / `ninja` overrides and it fails as:

```
libXft> Installing symlink pointing to libXft.so.2.3.9 to /nix/store/3d52wdwlqrylmqq82laik49s7gkfzyjg-libXft-2.3.9/lib/libXft.so.2
libXft> Installing symlink pointing to libXft.so.2 to /nix/store/3d52wdwlqrylmqq82laik49s7gkfzyjg-libXft-2.3.9/lib/libXft.so
libXft> sed: can't read /nix/store/22yx5hj903i0h4m5vq6c4yzxpspzswfr-libXft-2.3.9-dev/lib/pkgconfig/xft.pc: No such file or directory
```

Looks like `nixpkgs` does the `sed` to bring in freetype depends. I'm also not sure if we need an `--enable-malloc0returnsnull` equivalent for meson.

Left autotools for now.

> and the commit message/pr title is wrong.

Good point! Updated the versions.
