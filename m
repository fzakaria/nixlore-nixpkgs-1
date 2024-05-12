From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw-minecraft: merge glfw-wayland-minecraft into glfw
Date: Sun, 12 May 2024 16:22:02 +0000
Message-ID: <310073.rc1597670710@nixpkgs.nixlore.dev>
In-Reply-To: <310073@nixpkgs.nixlore.dev>
References: <310073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310073#discussion_r1597670710
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -32,21 +31,14 @@
> [...]
>  
>  , jdks ? [ jdk21 jdk17 jdk8 ]
>  , additionalLibs ? [ ]
>  , additionalPrograms ? [ ]
>  }:
>  
> -assert lib.assertMsg (withWaylandGLFW -> stdenv.isLinux) "withWaylandGLFW is only available on Linux";
> +assert lib.assertMsg (!withWaylandGLFW) "prismlauncher: withWaylandGLFW has no effect anymore.";

might be nice to add a comment here about when it was added (similar to pkgs/top-level/aliases.nix) or a TODO so we can know (when) to drop this
