From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Sat, 15 Mar 2025 15:31:17 +0000
Message-ID: <390150.rc1996978587@nixpkgs.nixlore.dev>
In-Reply-To: <390150.rc1996936241@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev> <390150.rc1996936241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#discussion_r1996978587
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
> @@ -67,8 +80,16 @@ stdenv.mkDerivation rec {
>        url = "https://patch-diff.githubusercontent.com/raw/pocoproject/poco/pull/4879.patch";
>        hash = "sha256-VFWuRuf0GPYFp43WKI8utl+agP+7a5biLg7m64EMnVo=";
>      })
> +    # failing on darwin, could perhaps be patched / a fix upstreamed later
> +    ./disable-broken-tests.patch

I haven't seen many conditionally applied patches for tests yet, outside of the largest ports like LibreOffice, and even there only for versions / variants, not for Darwin. Is this something that is usually done in nixpkgs that I haven't yet discovered?
