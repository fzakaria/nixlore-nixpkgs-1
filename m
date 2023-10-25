From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent: 4.5.5 -> 4.6.0 + other changes
Date: Wed, 25 Oct 2023 12:52:20 +0000
Message-ID: <263111.rc1371713751@nixpkgs.nixlore.dev>
In-Reply-To: <263111.rc1371704491@nixpkgs.nixlore.dev>
References: <263111@nixpkgs.nixlore.dev> <263111.rc1371704491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263111#discussion_r1371713751
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34881,7 +34881,13 @@ with pkgs;
>  
>    pyrosimple = callPackage ../applications/networking/p2p/pyrosimple { };
>  
> -  qbittorrent = libsForQt5.callPackage ../applications/networking/p2p/qbittorrent { };
> +  qbittorrent = qbittorrent-qt5;

The flag for the Qt6 variant is off by default for [v4.6.0](https://github.com/qbittorrent/qBittorrent/blob/release-4.6.0/CMakeLists.txt#L28) and for the [`v4_6_x` branch](https://github.com/qbittorrent/qBittorrent/blob/v4_6_x/CMakeLists.txt#L28). Also, see the theming issues mentioned above.
