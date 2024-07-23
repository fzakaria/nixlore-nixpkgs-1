From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: set sysconfdir as /etc
Date: Tue, 23 Jul 2024 04:12:09 +0000
Message-ID: <329269.c2244215325@nixpkgs.nixlore.dev>
In-Reply-To: <329269@nixpkgs.nixlore.dev>
References: <329269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329269#issuecomment-2244215325
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @0n-s can you test, please?

Don't really know how to do that at this point (baby NixOS user).

The test should be fairly simple, though, just run `strace mpv` & look for `/etc/mpv/mpv.conf`.

EDIT: whipped up this just now:
```
$ nix shell --override-flake nixpkgs 'github:atorres1985-contrib/nixpkgs/mpv' nixpkgs#mpv
error: builder for '/nix/store/2gsrvdzdi1xf7aag5a1jjcggj7x7vlbd-mpv-0.38.0.drv' failed with exit code 13;
       last 10 log lines:
       >   File "/nix/store/6ibnp3wdspc36lgyrayajd4hnqipf9xy-meson-1.4.0/lib/python3.12/site-packages/mesonbuild/minstall.py", line 409, in do_copyfile
       >     dirmaker.makedirs(outdir, exist_ok=True)
       >   File "/nix/store/6ibnp3wdspc36lgyrayajd4hnqipf9xy-meson-1.4.0/lib/python3.12/site-packages/mesonbuild/minstall.py", line 108, in makedirs
       >     self.makedirs_impl(path, exist_ok=exist_ok)
       >   File "/nix/store/6ibnp3wdspc36lgyrayajd4hnqipf9xy-meson-1.4.0/lib/python3.12/site-packages/mesonbuild/minstall.py", line 309, in makedirs
       >     os.makedirs(*args, **kwargs)
       >   File "<frozen os>", line 225, in makedirs
       > PermissionError: [Errno 13] Permission denied: '/etc/mpv'
       >
       > ERROR: Unhandled python OSError. This is probably not a Meson bug, but an issue with your build environment.
       For full logs, run 'nix log /nix/store/2gsrvdzdi1xf7aag5a1jjcggj7x7vlbd-mpv-0.38.0.drv'.
error: 1 dependencies of derivation '/nix/store/rbz1i7z3nljv8gsx6iw03kx7jplgsjb3-mpv-with-scripts-0.38.0.drv' failed to build
```
