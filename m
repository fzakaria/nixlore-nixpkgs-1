From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.5587 -> 1.7.5779
Date: Tue, 07 May 2024 21:40:01 +0000
Message-ID: <305509.rc1593135305@nixpkgs.nixlore.dev>
In-Reply-To: <305509.patch.f66076f374bf@nixpkgs.nixlore.dev>
References: <305509@nixpkgs.nixlore.dev> <305509.patch.f66076f374bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305509#discussion_r1593135305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
> @@ -1,65 +1,67 @@
> [...]
>    };
> +  inherit (qt6Packages)
> +    qtbase
> +    qtsvg
> +    qttools
> +    qtwayland
> +    wrapQtAppsHook
> +    ;

qt6Packages.callPackages should be used instead of inheriting here, like it was done before.
