From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_portaudio:_19.7.0_=E2=86=92_19.7.0-unstable-2?= =?utf-8?q?026-02-19;_portaudiocpp:_init?=
Date: Wed, 18 Feb 2026 16:49:08 +0000
Message-ID: <394989.rc2823364242@nixpkgs.nixlore.dev>
In-Reply-To: <394989.rc2819355869@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev> <394989.rc2819355869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989#discussion_r2823364242
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
> @@ -1,74 +1,85 @@
> [...]
>    postPatch = ''
> -    # workaround for the configure script which expects an absolute path
> -    export AR=$(which $AR)
> +    # remove prefix from library and include paths
> +    sed -E -i \
> +      -e 's/^(libdir=).*/\1@CMAKE_INSTALL_FULL_LIBDIR@/' \
> +      -e 's/^(includedir=).*/\1@CMAKE_INSTALL_FULL_INCLUDEDIR@/' \
> +      cmake/portaudio-2.0.pc.in

> The problem with `substituteInPlace` is that it does – as far as I can tell – not support pattern‐based substitutions.

Do we need them though? I think this would work:

```suggestion
    substituteInPlace cmake/portaudio-2.0.pc.in \
      --replace-fail 'libdir=''${prefix}/@CMAKE_INSTALL_LIBDIR@' \
                     'libdir=@CMAKE_INSTALL_FULL_LIBDIR@' \
      --replace-fail 'includedir=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' \
                     'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
```
