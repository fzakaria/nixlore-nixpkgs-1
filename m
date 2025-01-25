From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winePackages.{stable,unstable,staging,wayland}: * -> 10.0
Date: Sat, 25 Jan 2025 00:56:21 +0000
Message-ID: <376220.rc1929420361@nixpkgs.nixlore.dev>
In-Reply-To: <376220.patch.7386ced30152@nixpkgs.nixlore.dev>
References: <376220@nixpkgs.nixlore.dev> <376220.patch.7386ced30152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376220#discussion_r1929420361
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/wine-packages.nix b/pkgs/top-level/wine-packages.nix
> @@ -58,11 +58,9 @@ rec {
> [...]
> -    wineRelease = "wayland";
> -    waylandSupport = true;
> +    x11Support = false;
>    };
>    waylandFull = full.override {
> -    wineRelease = "wayland";
> -    waylandSupport = true;
> +    x11Support = false;

Originally when I started this PR I deprecated the wayland variants of wine, but since the wayland backend isn't enabled by default (it requires unsetting `DISPLAY`), I decided to leave them in as X-less variants.
