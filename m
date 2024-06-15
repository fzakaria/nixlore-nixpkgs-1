From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: fix wayland - remove legacy build, add deps
Date: Sat, 15 Jun 2024 20:47:51 +0000
Message-ID: <315205.rc1641469563@nixpkgs.nixlore.dev>
In-Reply-To: <315205.rc1636767800@nixpkgs.nixlore.dev>
References: <315205@nixpkgs.nixlore.dev> <315205.rc1636767800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315205#discussion_r1641469563
X-GitHub-Login: widlarizer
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

I like the proposed solution (the one starting with "Theoretically,"). Being an X11 user on Linux is still valid and on NixOS shouldn't require overrides. Only problem is, looking at all-packages.nix for inspiration, I don't see a way of having one or two flavors of a package depending on the system. I'll leave that bit to a potential followup by @paveloom
