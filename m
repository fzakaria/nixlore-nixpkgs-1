From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panda3ds: init at 0.8.0-unstable-2024-11-12
Date: Wed, 13 Nov 2024 23:16:14 +0000
Message-ID: <355669.rc1841309611@nixpkgs.nixlore.dev>
In-Reply-To: <355669.patch.31eae88e3634@nixpkgs.nixlore.dev>
References: <355669@nixpkgs.nixlore.dev> <355669.patch.31eae88e3634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355669#discussion_r1841309611
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/panda3ds/package.nix b/pkgs/by-name/pa/panda3ds/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +
> +  # (vulkan is currently not supported with qtgui and will cause a segfault, so don't even bother trying to compile it)
> +  withVulkan ? stdenv.hostPlatform.isLinux && !withQtGui,
> +  withOpenGL ? stdenv.hostPlatform.isLinux || withQtGui,
> +  withMetal ? stdenv.hostPlatform.isDarwin,
> +  withLuaJIT ? true,
> +  withQtGui ? false,
> +  withQtWayland ? false, # (broken)

Is there any reason to have this option if it is broken? It could be re-added once support works with the package, and that wouldn't be a breaking change to re-add it.


Nit, non-blocking: Also, I'd personally prefer(though this is a personal thing) that the `withQtGUI` option be renamed to `withQt` instead, so that it can be a more generic option.
