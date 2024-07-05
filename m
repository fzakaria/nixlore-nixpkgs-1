From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {audacious, audacious-plugins}: 4.3.1 -> 4.4, port to qt6
Date: Fri, 05 Jul 2024 17:21:23 +0000
Message-ID: <324857.rc1667011128@nixpkgs.nixlore.dev>
In-Reply-To: <324857.patch.ffd8cb921747@nixpkgs.nixlore.dev>
References: <324857@nixpkgs.nixlore.dev> <324857.patch.ffd8cb921747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324857#discussion_r1667011128
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29447,12 +29447,11 @@ with pkgs;
> [...]
> -  audacious = libsForQt5.callPackage ../applications/audio/audacious { };
> -  audacious-plugins = libsForQt5.callPackage ../applications/audio/audacious/plugins.nix {
> +  audacious = qt6Packages.callPackage ../applications/audio/audacious { };
> +  audacious-plugins = qt6Packages.callPackage ../applications/audio/audacious/plugins.nix {
>      # Avoid circular dependency
>      audacious = audacious.override { audacious-plugins = null; };
>    };
> -  audaciousQt5 = audacious;

Please add an alias throwing this older version.
