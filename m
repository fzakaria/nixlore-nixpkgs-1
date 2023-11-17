From: "mythmon" <mythmon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Keymapp
Date: Fri, 17 Nov 2023 17:37:54 +0000
Message-ID: <266113.c1816829777@nixpkgs.nixlore.dev>
In-Reply-To: <266113@nixpkgs.nixlore.dev>
References: <266113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266113#issuecomment-1816829777
X-GitHub-Login: mythmon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's helpful, I packaged this for Arch in the AUR here: https://aur.archlinux.org/packages/zsa-keymapp-bin. Notably, Florian from ZSA reached out to me and provided a version-pinned URL, which I'm using in that package, and they said that all future releases will also have specific version URLs.

https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-1.0.5.tar.gz

And because I know that Nix is a bit stricter about dependencies, I think this might be helpful:

```
$ namcap zsa-keymapp-bin-1.0.5-1-x86_64.pkg.tar
zsa-keymapp-bin W: ELF file ('usr/bin/keymapp') lacks FULL RELRO, check LDFLAGS.
zsa-keymapp-bin W: ELF file ('usr/bin/keymapp') lacks PIE.
zsa-keymapp-bin W: Unused shared library '/usr/lib/libresolv.so.2' by file ('usr/bin/keymapp')
zsa-keymapp-bin W: Unused shared library '/usr/lib/libpthread.so.0' by file ('usr/bin/keymapp')
zsa-keymapp-bin W: Dependency gdk-pixbuf2 detected and implicitly satisfied (libraries ['usr/lib/libgdk_pixbuf-2.0.so.0'] needed in files ['usr/bin/keymapp'])
zsa-keymapp-bin W: Dependency glibc detected and implicitly satisfied (libraries ['usr/lib/libc.so.6', 'usr/lib/libpthread.so.0', 'usr/lib/libresolv.so.2'] needed in files ['usr/bin/keymapp'])
zsa-keymapp-bin W: Dependency gcc-libs detected and implicitly satisfied (libraries ['usr/lib/libstdc++.so.6', 'usr/lib/libgcc_s.so.1'] needed in files ['usr/bin/keymapp'])
zsa-keymapp-bin W: Dependency systemd-libs detected and implicitly satisfied (libraries ['usr/lib/libudev.so.1'] needed in files ['usr/bin/keymapp'])
zsa-keymapp-bin W: Dependency glib2 detected and implicitly satisfied (libraries ['usr/lib/libgobject-2.0.so.0', 'usr/lib/libglib-2.0.so.0', 'usr/lib/libgio-2.0.so.0'] needed in files ['usr/bin/keymapp'])
zsa-keymapp-bin W: Dependency included, but may not be needed ('zsa-udev')
```
