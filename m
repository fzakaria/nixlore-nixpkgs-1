From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.20.0 -> 1.20.3
Date: Tue, 27 May 2025 11:30:02 +0000
Message-ID: <409904.rc2108939104@nixpkgs.nixlore.dev>
In-Reply-To: <409904.rc2107417446@nixpkgs.nixlore.dev>
References: <409904@nixpkgs.nixlore.dev> <409904.rc2107417446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409904#discussion_r2108939104
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "flatpak";
>      repo = "xdg-desktop-portal";
>      tag = finalAttrs.version;
> -    hash = "sha256-FHMa8fTr8qNEM5WptuMjMs/XOsvmFxi8pDaCrwJ3/ww=";
> +    hash = "sha256-ntTGEsk8GlXkp3i9RtF+T7jqnNdL2GVbu05d68WVTYc=";
>    };
>  
>    patches = [

(See also https://github.com/nix-community/home-manager/issues/7124: I think 1.20.3 with nix-pkgdatadir-env.patch dropped will allow home-manager and NixOS `xdg.portal.extraPortals` to naturally coexist.

I was planning to test/look into that after 1.20.3 landed with the patch still included, as I hadn't tracked down if further changes like that `pathsToLink` one would be required: on my own system `/run/current-system/sw/share` is on `XDG_DATA_DIRS`, which I think means that with that upstream change it'll search the location previously specified with `NIX_XDG_DESKTOP_PORTAL_DIR` with no further changes, but I haven't tested/confirmed all that yet.)
