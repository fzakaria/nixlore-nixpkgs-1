From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: add missing substitutions in glfw3
Date: Sun, 30 Jun 2024 02:33:06 +0000
Message-ID: <323510.rc1660055858@nixpkgs.nixlore.dev>
In-Reply-To: <323510.patch.543efca465ee@nixpkgs.nixlore.dev>
References: <323510@nixpkgs.nixlore.dev> <323510.patch.543efca465ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323510#discussion_r1660055858
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x.nix b/pkgs/development/libraries/glfw/3.x.nix
> @@ -51,6 +51,18 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace src/wl_init.c \
> +      --replace "libwayland-client.so.0" "${lib.getLib wayland}/lib/libwayland-client.so.0"
> +
> +    substituteInPlace src/wl_init.c \
> +      --replace "libwayland-cursor.so.0" "${lib.getLib wayland}/lib/libwayland-cursor.so.0"
> +
> +    substituteInPlace src/wl_init.c \
> +      --replace "libwayland-egl.so.1" "${lib.getLib wayland}/lib/libwayland-egl.so.1"

you can chain them all in one command, and `--replace` is deprecated
```suggestion
      --replace-fail "libxkbcommon.so.0" "${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0" \
      --replace-fail "libdecor-0.so.0" "${lib.getLib libdecor}/lib/libdecor-0.so.0" \
      --replace-fail "libwayland-client.so.0" "${lib.getLib wayland}/lib/libwayland-client.so.0" \
      --replace-fail "libwayland-cursor.so.0" "${lib.getLib wayland}/lib/libwayland-cursor.so.0" \
      --replace-fail "libwayland-egl.so.1" "${lib.getLib wayland}/lib/libwayland-egl.so.1"
```
