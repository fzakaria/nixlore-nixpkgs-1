From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.1.20 -> 1.1.24
Date: Sat, 31 Aug 2024 13:53:56 +0000
Message-ID: <334890.c2322904193@nixpkgs.nixlore.dev>
In-Reply-To: <334890@nixpkgs.nixlore.dev>
References: <334890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334890#issuecomment-2322904193
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should we re-open it? Or even to 1.1.25
> 
> ```
> shrinking RPATHs of ELF executables and libraries in /nix/store/zfmdy0j1q714hb2xgqdgpcw7zwm65jjc-bun-1.1.25
> shrinking /nix/store/zfmdy0j1q714hb2xgqdgpcw7zwm65jjc-bun-1.1.25/bin/bun
> checking for references to /build/ in /nix/store/zfmdy0j1q714hb2xgqdgpcw7zwm65jjc-bun-1.1.25...
> patching script interpreter paths in /nix/store/zfmdy0j1q714hb2xgqdgpcw7zwm65jjc-bun-1.1.25
> stripping (with command strip and flags -S -p) in  /nix/store/zfmdy0j1q714hb2xgqdgpcw7zwm65jjc-bun-1.1.25/bin
> automatically fixing dependencies for ELF files
> {'append_rpaths': [],
>  'extra_args': [],
>  'ignore_missing': [],
>  'libs': [PosixPath('/nix/store/q94i3svccgqabp0c8izrn9kwxyfcn7gk-openssl-3.0.14-dev/lib'),
>           PosixPath('/nix/store/zx8h9rnqvvwl36xv3pvvy91fxnsnahl7-openssl-3.0.14-bin/lib'),
>           PosixPath('/nix/store/sgcjvcgs6rj7cqp2y136ibzs4056jzkj-openssl-3.0.14/lib')],
>  'paths': [PosixPath('/nix/store/zfmdy0j1q714hb2xgqdgpcw7zwm65jjc-bun-1.1.25')],
>  'recursive': True,
>  'runtime_dependencies': []}
> setting interpreter of /nix/store/zfmdy0j1q714hb2xgqdgpcw7zwm65jjc-bun-1.1.25/bin/bun
> searching for dependencies of /nix/store/zfmdy0j1q714hb2xgqdgpcw7zwm65jjc-bun-1.1.25/bin/bun
>     libc.so.6 -> found: /nix/store/kz7xglxzhad64v667wwpn8vrxhjwcbna-glibc-2.39-52/lib
>     libpthread.so.0 -> found: /nix/store/kz7xglxzhad64v667wwpn8vrxhjwcbna-glibc-2.39-52/lib
>     libdl.so.2 -> found: /nix/store/kz7xglxzhad64v667wwpn8vrxhjwcbna-glibc-2.39-52/lib
>     libm.so.6 -> found: /nix/store/kz7xglxzhad64v667wwpn8vrxhjwcbna-glibc-2.39-52/lib
> setting RPATH to: /nix/store/kz7xglxzhad64v667wwpn8vrxhjwcbna-glibc-2.39-52/lib
> auto-patchelf: 0 dependencies could not be satisfied
> rewriting symlink /nix/store/zfmdy0j1q714hb2xgqdgpcw7zwm65jjc-bun-1.1.25/bin/bunx to be relative to /nix/store/zfmdy0j1q714hb2xgqdgpcw7zwm65jjc-bun-1.1.25
> Running phase: postPatchelf
> @nix {"action":"setPhase","phase":"postPatchelf"}
> /nix/store/mi0fh6mm5n693pz4c5p5p63jjs4w11mi-stdenv-linux/setup: line 1705:    82 Segmentation fault      SHELL="bash" $out/bin/bun completions $completions_dir
> ```
> 
> Bun 1.1.25 have not fix their segfault issue yet :(

What about 1.1.26?

Works on Darwin systems that is a check. 
Looking to test specifically on nixos `aarch64-linux` using a raspberry pi, wherever my sd card is.
