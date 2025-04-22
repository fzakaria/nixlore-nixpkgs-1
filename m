From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_{libGL,libGLU,libglut}:_don=E2=80=99t_use_depre?= =?utf-8?q?cated_stubs_on_Darwin?=
Date: Tue, 22 Apr 2025 21:34:55 +0000
Message-ID: <400427.rc2054919771@nixpkgs.nixlore.dev>
In-Reply-To: <400427.rc2054844183@nixpkgs.nixlore.dev>
References: <400427@nixpkgs.nixlore.dev> <400427.rc2054844183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400427#discussion_r2054919771
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9785,38 +9785,40 @@ with pkgs;
> [...]
> +  # On macOS, the SDK provides the OpenGL framework in `stdenv`.
> +  # Packages that still need GLX specifically can pull in `libGLX`
> +  # instead. If you have a package that should work without X11 but it
> +  # can’t find the library, it may help to add the path to
> +  # `env.NIX_CFLAGS_COMPILE`:
>    #
> -  #     -L${libGL}/Library/Frameworks/OpenGL.framework/Versions/Current/Libraries
> +  #     -L$SDKROOT/System/Library/Frameworks/OpenGL.framework/Versions/Current/Libraries

Amended appropriately. Though since only one package in the tree even does this, probably it wasn’t even worth documenting.
