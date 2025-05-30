From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvi: Fix build by applying Debian patches and enabling wide chars
Date: Fri, 30 May 2025 18:56:37 +0000
Message-ID: <410629.rc2116473027@nixpkgs.nixlore.dev>
In-Reply-To: <410629.patch.f16fbc7b2980@nixpkgs.nixlore.dev>
References: <410629@nixpkgs.nixlore.dev> <410629.patch.f16fbc7b2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410629#discussion_r2116473027
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvi/package.nix b/pkgs/by-name/nv/nvi/package.nix
> @@ -2,48 +2,66 @@
> [...]
> +    "--disable-threads"
> +    "--without-x"
> +    "--with-gnu-ld=yes"
> +    # "ac_cv_path_vi_cv_path_sendmail=sendmail"
> +    "vi_cv_path_preserve=/tmp"
> +    "vi_cv_path_shell=/bin/sh"
> +    "vi_cv_revoke=no"
> +  ];

There are a few options that do not change the result. At least in my tests on a x86_64-linux machine. And I believe they should be dropped.

- `"--disable-curses"`: Not sure what this one does.. The `configure --help` only mentions `--with-curses` (or `without-curses`). But disabling it breaks the build.
- `"--enable-static"`: configure script builds libvi.so (dynamic) and libvi.a (static) by default.
- `"--disable-threads"`: this is optional, no need to disable
- `"--without-x"`: this is optional, no need to disable
- `"--with-gnu-ld=yes"`: automatic deteciton seems to work just fine
- `"vi_cv_revoke=no"`: This is a non-linux syscall, autodetection works fine. (nvi is marked broken on Darwin anyway. Or am I missing some platform?)

To verify that the options do not change the result in a meaningful way I ran:
```shell
# chekout this PR
nix build .#nvi
mv result reference
# drop options mentioned above
nix build .#nvi
diffoscope result/ reference/
```
The only observed change is a nix store path included in `lib/libvi.la`.
