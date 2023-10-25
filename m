From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent: 4.5.5 -> 4.6.0 + other changes
Date: Wed, 25 Oct 2023 12:29:33 +0000
Message-ID: <263111.rc1371677122@nixpkgs.nixlore.dev>
In-Reply-To: <263111.patch.42132a930e30@nixpkgs.nixlore.dev>
References: <263111@nixpkgs.nixlore.dev> <263111.patch.42132a930e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263111#discussion_r1371677122
X-GitHub-Login: wineee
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
> +  qbittorrent-qt5 = libsForQt5.callPackage ../applications/networking/p2p/qbittorrent {

```suggestion
  qbittorrent = libsForQt5.callPackage ../applications/networking/p2p/qbittorrent {
```

Add remove `qbittorrent = qbittorrent-qt5;`, do not add unnecessary aliases
