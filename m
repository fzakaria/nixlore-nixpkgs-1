From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: fix wayland - remove legacy build, add deps
Date: Wed, 12 Jun 2024 16:21:54 +0000
Message-ID: <315205.rc1636767800@nixpkgs.nixlore.dev>
In-Reply-To: <315205.patch.aefaf8f50bfb@nixpkgs.nixlore.dev>
References: <315205@nixpkgs.nixlore.dev> <315205.patch.aefaf8f50bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315205#discussion_r1636767800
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

The `LEGACY` flag is about choosing between GLFW and Wayland backends on Linux systems. Meaning, as of right now, the legacy build works both on X11 and Wayland (or should I say, used to work before https://github.com/NixOS/nixpkgs/issues/308220), so the use of the flag is not really an issue of X11 vs. Wayland. In the mean time, GLFW is still the default on all other platforms (including Darwin, which we support).

I agreed with the creation of the `x11` package before, but now I think that we probably shouldn't add the legacy build to the binary cache. This also leads us to having two identical packages on Darwin systems (since the `LEGACY` flag is ignored there). So, this line should be deleted, and the release note should mention the use of the flag instead.
