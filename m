From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: fix wayland - remove legacy build, add deps
Date: Fri, 14 Jun 2024 13:40:15 +0000
Message-ID: <315205.rc1639848206@nixpkgs.nixlore.dev>
In-Reply-To: <315205.rc1636767800@nixpkgs.nixlore.dev>
References: <315205@nixpkgs.nixlore.dev> <315205.rc1636767800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315205#discussion_r1639848206
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7584,7 +7584,7 @@ with pkgs;
>  
>    tracker = callPackage ../development/libraries/tracker { };
>  
> -  tracy = callPackage ../development/tools/tracy { };
> +  tracy-x11 = callPackage ../by-name/tr/tracy/package.nix { withWayland = false; };

As I described above, this is more of a GLFW vs. custom Wayland backend issue, rather than an X11 vs. Wayland issue. On Darwin, two identical packages will be cached with the current set of changes, and the `-x11` postfix doesn't really mean anything on that platform.

I wouldn't say it's painful to override one attribute if the legacy build is needed, but... If @widlarizer still wants to create a separate package, then he needs to make conditional changes to `pname` (different name is required to cache a different derivation) and `meta.platforms`.

Theoretically, we would have the `tracy-wayland` package for Linux only and `tracy-glfw` for both Linux and Darwin (the latter is the way it is packaged now). Then, one of those would conditionally be chosen as `tracy`.
