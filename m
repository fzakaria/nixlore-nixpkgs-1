From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Sun, 02 Jun 2024 17:16:09 +0000
Message-ID: <289690.rc1623580233@nixpkgs.nixlore.dev>
In-Reply-To: <289690.rc1623434179@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev> <289690.rc1623434179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1623580233
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19677,14 +19677,21 @@ with pkgs;
> [...]
> -  texinfo413 = callPackage ../development/tools/misc/texinfo/4.13a.nix { };
> -  texinfo4 = texinfo413;
> -  texinfo5 = callPackage ../development/tools/misc/texinfo/5.2.nix { };
> -  texinfo6_5 = callPackage ../development/tools/misc/texinfo/6.5.nix { }; # needed for allegro
> -  texinfo6_7 = callPackage ../development/tools/misc/texinfo/6.7.nix { }; # needed for gpm, iksemel and fwknop
> -  texinfo6 = callPackage ../development/tools/misc/texinfo/6.8.nix { };
> -  texinfo7 = callPackage ../development/tools/misc/texinfo/7.0.nix { };
> +  texinfo-versions = callPackages ../development/tools/misc/texinfo { };

Personally I find this a bit misleading in the sense that `texinfoPackages` might mean _additional_ packages _for_ texinfo (similar to `python3Packages` or `nodePackages`) rather than different version _of_ texinfo.
How could this ambiguity be avoided?
