From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qbittorrent: 5.0.1 -> 5.0.2; move to by-name; modernize derivation
Date: Sat, 23 Nov 2024 00:32:33 +0000
Message-ID: <358115.rc1854941878@nixpkgs.nixlore.dev>
In-Reply-To: <358115.rc1854131043@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev> <358115.rc1854131043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115#discussion_r1854941878
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15457,11 +15457,6 @@ with pkgs;
>  
>    pure-maps = libsForQt5.callPackage ../applications/misc/pure-maps { };
>  
> -  qbittorrent = qt6Packages.callPackage ../applications/networking/p2p/qbittorrent {
> -    inherit (darwin.apple_sdk.frameworks) Cocoa;
> -  };
> -  qbittorrent-nox = qbittorrent.override { guiSupport = false; };
> -

Cocoa is not needed in the new apple SDK pattern
