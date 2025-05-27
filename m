From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.20.0 -> 1.20.3
Date: Tue, 27 May 2025 12:08:43 +0000
Message-ID: <409904.rc2109014561@nixpkgs.nixlore.dev>
In-Reply-To: <409904.rc2107417446@nixpkgs.nixlore.dev>
References: <409904@nixpkgs.nixlore.dev> <409904.rc2107417446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409904#discussion_r2109014561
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

Ah, thanks for the background, I think I see. (The current patch's approach also depends on `share/xdg-desktop-portal/portals` (or a superset like all of `share`) getting linked, but if you drop `NIX_XDG_DESKTOP_PORTAL_DIR` that'd leave it entirely implicit that xdg-desktop-portal relies on that link, and then if #47173 is fixed that'll break... So better to add the explicit `pathsToLink` now rather than leaving that as a future landmine(?))

If the patch is dropped on master I may request backporting that to 25.05 after doing a bit more research (since that referenced home-manager issue seems to be new in 25.05 and I haven't tracked down why 24.11 was unaffected yet), I'll keep an eye out and send a PR, thanks for all the work :)
