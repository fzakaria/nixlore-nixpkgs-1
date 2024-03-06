From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthingtray: install app bundle in `/Applications`
Date: Wed, 06 Mar 2024 17:21:14 +0000
Message-ID: <293766.rc1514884775@nixpkgs.nixlore.dev>
In-Reply-To: <293766.rc1514611316@nixpkgs.nixlore.dev>
References: <293766@nixpkgs.nixlore.dev> <293766.rc1514611316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293766#discussion_r1514884775
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35239,18 +35239,18 @@ with pkgs;
> [...]
>      plasmoidSupport = false;
>      systemdSupport = true;
>    };
> -  syncthingtray-qt6 = kdePackages.callPackage ../applications/misc/syncthingtray {
> -    # renamed in KF5 -> KF6
> -    plasma-framework = kdePackages.libplasma;
> -  };
> +  syncthingtray-qt5 = libsForQt5.callPackage ../applications/misc/syncthingtray { };

TBH I haven't thought about a lot, but I think there are many people out there who don't use KDE and don't have a lot of QT packages, and the packages they use don't support qt6 yet, and they'd wish to not depend on qt6 if they don't have to. OTH, adding a new qt5 attribute could be going against progress, so I won't mind removing it.
