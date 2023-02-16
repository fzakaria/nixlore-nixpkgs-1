From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plugins don't work well for nixpkgs or NixOS
Date: Thu, 16 Feb 2023 07:48:45 +0000
Message-ID: <295035.c1988793576@nixpkgs.nixlore.dev>
In-Reply-To: <295035@nixpkgs.nixlore.dev>
References: <295035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295035#issuecomment-1988793576
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have more plugin examples that silently break on `nixos-rebuild switch`:

```
$ env | fgrep nix/store
GIO_EXTRA_MODULES=/nix/store/i0j80sadwj1hlbplqd4ygkfrlr3q1kzx-dconf-0.40.0-lib/lib/gio/modules

$ lddtree /nix/store/i0j80sadwj1hlbplqd4ygkfrlr3q1kzx-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/i0j80sadwj1hlbplqd4ygkfrlr3q1kzx-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so (interpreter => None)
    libglib-2.0.so.0 => /nix/store/jzh15bi6zablx3d9s928w3lgqy6and91-glib-2.74.3/lib/libglib-2.0.so.0
        libpcre2-8.so.0 => /nix/store/3lbgw28yzqxf96wvr8frbpsb8khz19yl-pcre2-10.42/lib/libpcre2-8.so.0
    libgio-2.0.so.0 => /nix/store/jzh15bi6zablx3d9s928w3lgqy6and91-glib-2.74.3/lib/libgio-2.0.so.0
        libgmodule-2.0.so.0 => /nix/store/jzh15bi6zablx3d9s928w3lgqy6and91-glib-2.74.3/lib/libgmodule-2.0.so.0
        libz.so.1 => /nix/store/9dz5lmff9ywas225g6cpn34s0wbldnxa-zlib-1.2.13/lib/libz.so.1
        libmount.so.1 => /nix/store/2vx26jr5gib9ppjc6bxw03xrc9z3mf8c-util-linux-minimal-2.38.1-lib/lib/libmount.so.1
            libblkid.so.1 => /nix/store/2vx26jr5gib9ppjc6bxw03xrc9z3mf8c-util-linux-minimal-2.38.1-lib/lib/libblkid.so.1
            ld-linux-x86-64.so.2 => /nix/store/lqz6hmd86viw83f9qll2ip87jhb7p1ah-glibc-2.35-224/lib/ld-linux-x86-64.so.2
        libselinux.so.1 => /nix/store/5dyx08pwri1982dqcwfxf8530b9ffs91-libselinux-3.3/lib/libselinux.so.1
            libpcre.so.1 => /nix/store/rxm8zji9mijl6hghi9gyazfmi24xcxjj-pcre-8.45/lib/libpcre.so.1
            libdl.so.2 => /nix/store/lqz6hmd86viw83f9qll2ip87jhb7p1ah-glibc-2.35-224/lib/libdl.so.2
    libgobject-2.0.so.0 => /nix/store/jzh15bi6zablx3d9s928w3lgqy6and91-glib-2.74.3/lib/libgobject-2.0.so.0
        libffi.so.8 => /nix/store/bmnh7b67zx6l5wi6vgjvsfwrzw7ivfph-libffi-3.4.4/lib/libffi.so.8
    libc.so.6 => /nix/store/lqz6hmd86viw83f9qll2ip87jhb7p1ah-glibc-2.35-224/lib/libc.so.6
```

I think environment like that makes `gvfs` un-upgradeable with `nixos-rebuild switch`.
