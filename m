From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw-minecraft: merge glfw-wayland-minecraft into glfw
Date: Tue, 28 May 2024 08:51:01 +0000
Message-ID: <310073.rc1616847891@nixpkgs.nixlore.dev>
In-Reply-To: <310073.r2082156606@nixpkgs.nixlore.dev>
References: <310073@nixpkgs.nixlore.dev> <310073.r2082156606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310073#discussion_r1616847891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -32,21 +31,16 @@
> [...]
>  , additionalLibs ? [ ]
>  , additionalPrograms ? [ ]
>  }:
>  
> -assert lib.assertMsg (withWaylandGLFW -> stdenv.isLinux) "withWaylandGLFW is only available on Linux";
> +# Deprecated on 2024-05-08
> +# Remove after 24.05 branch-off
> +assert lib.assertMsg (!withWaylandGLFW) "prismlauncher: withWaylandGLFW has no effect anymore.";

```suggestion
```

People will notice the error when the input is no longer available
