From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.20.0 -> 1.20.3
Date: Tue, 27 May 2025 11:42:38 +0000
Message-ID: <409904.rc2108966398@nixpkgs.nixlore.dev>
In-Reply-To: <409904.rc2107417446@nixpkgs.nixlore.dev>
References: <409904@nixpkgs.nixlore.dev> <409904.rc2107417446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409904#discussion_r2108966398
X-GitHub-Login: jtojnar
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

Yes, [`/run/current-system/sw/share`](https://github.com/NixOS/nixpkgs/blob/caed1d82a464d052a16c41d44c261610ea14c644/nixos/modules/programs/environment.nix#L30) will be in [`XDG_DATA_DIRS`](https://github.com/NixOS/nixpkgs/blob/caed1d82a464d052a16c41d44c261610ea14c644/nixos/modules/programs/environment.nix#L51) but it is not guaranteed that `share/xdg-desktop-portal/portals` of packages installed through `environment.systemPackages` will end up in `/run/current-system/sw/share`, see https://github.com/NixOS/nixpkgs/issues/47173

It is probably best to merge this as is (so it can be backported), and then drop the patch only on master.
