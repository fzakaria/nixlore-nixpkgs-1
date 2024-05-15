From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: fix build for native FreeBSD
Date: Wed, 15 May 2024 08:28:42 +0000
Message-ID: <311779.rc1601187167@nixpkgs.nixlore.dev>
In-Reply-To: <311779.patch.497d4b38369a@nixpkgs.nixlore.dev>
References: <311779@nixpkgs.nixlore.dev> <311779.patch.497d4b38369a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311779#discussion_r1601187167
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/007-freebsd-pkgconfig-path.patch b/pkgs/by-name/me/meson/007-freebsd-pkgconfig-path.patch
> @@ -0,0 +1,14 @@
> [...]
> +         if pkgroot is None:
> +             if mesonlib.is_freebsd():
> +-                pkgroot = os.path.join(_as_str(state.environment.coredata.get_option(mesonlib.OptionKey('prefix'))), 'libdata', 'pkgconfig')
> +-                pkgroot_name = os.path.join('{prefix}', 'libdata', 'pkgconfig')
> ++                pass
> ++                #pkgroot = os.path.join(_as_str(state.environment.coredata.get_option(mesonlib.OptionKey('prefix'))), 'libdata', 'pkgconfig')
> ++                #pkgroot_name = os.path.join('{prefix}', 'libdata', 'pkgconfig')
> +             elif mesonlib.is_haiku():

Can't we just delete the whole is_freebsd branch?
