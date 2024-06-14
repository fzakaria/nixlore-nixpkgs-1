From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: fix wayland - remove legacy build, add deps
Date: Fri, 14 Jun 2024 11:53:47 +0000
Message-ID: <315205.rc1639710691@nixpkgs.nixlore.dev>
In-Reply-To: <315205.rc1636767800@nixpkgs.nixlore.dev>
References: <315205@nixpkgs.nixlore.dev> <315205.rc1636767800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315205#discussion_r1639710691
X-GitHub-Login: flokli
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

> I agreed with the creation of the x11 package before, but now I think that we probably shouldn't add the legacy build to the binary cache

I think it's valid to have both in there. We have both X11 and Wayland users, and shouldn't make it unnecessarily painful for X11 users. We build so much other less useful stuff, I think it's fine to build both flavours.
