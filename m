From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent: 4.5.5 -> 4.6.0 + other changes
Date: Wed, 25 Oct 2023 13:08:11 +0000
Message-ID: <263111.rc1371735219@nixpkgs.nixlore.dev>
In-Reply-To: <263111.rc1371704491@nixpkgs.nixlore.dev>
References: <263111@nixpkgs.nixlore.dev> <263111.rc1371704491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263111#discussion_r1371735219
X-GitHub-Login: Tungsten842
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

> The flag for the Qt6 variant is [off by default](https://github.com/qbittorrent/qBittorrent/blob/release-4.6.0/CMakeLists.txt#L28) for this version. Also, see the theming issues mentioned above.
> 
> That said, I believe the authors already removed the support for Qt5 on `master` ([the flag is gone](https://github.com/qbittorrent/qBittorrent/blob/35e4b35d125983051a25173d595119d99b7bda3a/CMakeLists.txt)).

Yes, but every version that they officially ships uses qt6 by default, ubuntu, arch and fedora use qt6 by default as well. I don't think that we should diverge from upstream intentionally, if someone has a setup that doesn't support theming qbittorrent he can just use the qt5 version. With kde for example dark themes work just fine.
