From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unibear: init at 0.4.2
Date: Mon, 02 Jun 2025 13:53:24 +0000
Message-ID: <413207.c2930848067@nixpkgs.nixlore.dev>
In-Reply-To: <413207@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207#issuecomment-2930848067
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you missing the phases after prebuild and before prebuild?

I guess not? Here is the complete log output of running `nix build .#unibear -L`:
```log
unibear> Running phase: patchPhase
unibear> Running phase: updateAutotoolsGnuConfigScriptsPhase
unibear> Running phase: configurePhase
unibear> no configure script, doing nothing
unibear> Running phase: buildPhase
unibear> no Makefile or custom buildPhase, doing nothing
unibear> Running phase: installPhase
unibear> Running phase: fixupPhase
unibear> shrinking RPATHs of ELF executables and libraries in /nix/store/2qzmzxipa8197vwg4avb3mhl1aibrnin-unibear-0.4.2
unibear> shrinking /nix/store/2qzmzxipa8197vwg4avb3mhl1aibrnin-unibear-0.4.2/bin/unibear
unibear> checking for references to /build/ in /nix/store/2qzmzxipa8197vwg4avb3mhl1aibrnin-unibear-0.4.2...
unibear> patching script interpreter paths in /nix/store/2qzmzxipa8197vwg4avb3mhl1aibrnin-unibear-0.4.2
unibear> stripping (with command strip and flags -S -p) in  /nix/store/2qzmzxipa8197vwg4avb3mhl1aibrnin-unibear-0.4.2/bin
unibear> automatically fixing dependencies for ELF files
unibear> {'add_existing': True,
unibear>  'append_rpaths': [],
unibear>  'extra_args': [],
unibear>  'ignore_missing': [],
unibear>  'keep_libc': False,
unibear>  'libs': [PosixPath('/nix/store/kyq89jb65673kmsl1fz3v3h40vzlb62l-auto-patchelf-hook/lib'),
unibear>           PosixPath('/nix/store/hdahk0qbx9i51wvpwy490mbs9nclxp4n-auto-patchelf-0-unstable-2024-08-14/lib'),
unibear>           PosixPath('/nix/store/dyqmjp3wzcxrwlqhzlzvlw12jir1snlh-binutils-wrapper-2.44/lib'),
unibear>           PosixPath('/nix/store/2jc1jmzis19adawjwhl8qhdvh7vlbk0q-patchelf-0.15.0/lib'),
unibear>           PosixPath('/nix/store/lmc7x75jvrca79fc2r2j1frmklzvh04h-update-autotools-gnu-config-scripts-hook/lib'),
unibear>           PosixPath('/nix/store/jjhw2phnaip4kg0qjas3x3fsaifi8y0w-no-broken-symlinks.sh/lib'),
unibear>           PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
unibear>           PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
unibear>           PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
unibear>           PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
unibear>           PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
unibear>           PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
unibear>           PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
unibear>           PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
unibear>           PosixPath('/nix/store/hxv896faph0rqxjq2ycxpcrbnngc95sz-patch-shebangs.sh/lib'),
unibear>           PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
unibear>           PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
unibear>           PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
unibear>           PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
unibear>           PosixPath('/nix/store/kyq89jb65673kmsl1fz3v3h40vzlb62l-auto-patchelf-hook/lib'),
unibear>           PosixPath('/nix/store/hdahk0qbx9i51wvpwy490mbs9nclxp4n-auto-patchelf-0-unstable-2024-08-14/lib'),
unibear>           PosixPath('/nix/store/dyqmjp3wzcxrwlqhzlzvlw12jir1snlh-binutils-wrapper-2.44/lib'),
unibear>           PosixPath('/nix/store/2jc1jmzis19adawjwhl8qhdvh7vlbk0q-patchelf-0.15.0/lib'),
unibear>           PosixPath('/nix/store/lmc7x75jvrca79fc2r2j1frmklzvh04h-update-autotools-gnu-config-scripts-hook/lib'),
unibear>           PosixPath('/nix/store/jjhw2phnaip4kg0qjas3x3fsaifi8y0w-no-broken-symlinks.sh/lib'),
unibear>           PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
unibear>           PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
unibear>           PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
unibear>           PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
unibear>           PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
unibear>           PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
unibear>           PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
unibear>           PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
unibear>           PosixPath('/nix/store/hxv896faph0rqxjq2ycxpcrbnngc95sz-patch-shebangs.sh/lib'),
unibear>           PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
unibear>           PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
unibear>           PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
unibear>           PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib'),
unibear>           PosixPath('/nix/store/6hqzbvz50bm87hcj4qfn51gh7arxj8a6-gcc-14.2.1.20250322-libgcc/lib')],
unibear>  'paths': [PosixPath('/nix/store/2qzmzxipa8197vwg4avb3mhl1aibrnin-unibear-0.4.2')],
unibear>  'recursive': True,
unibear>  'runtime_dependencies': []}
unibear> setting interpreter of /nix/store/2qzmzxipa8197vwg4avb3mhl1aibrnin-unibear-0.4.2/bin/unibear
unibear> searching for dependencies of /nix/store/2qzmzxipa8197vwg4avb3mhl1aibrnin-unibear-0.4.2/bin/unibear
unibear>     libgcc_s.so.1 -> found: /nix/store/6hqzbvz50bm87hcj4qfn51gh7arxj8a6-gcc-14.2.1.20250322-libgcc/lib
unibear> setting RPATH to: /nix/store/6hqzbvz50bm87hcj4qfn51gh7arxj8a6-gcc-14.2.1.20250322-libgcc/lib
unibear> auto-patchelf: 0 dependencies could not be satisfied
```
