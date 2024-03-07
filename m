From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthingtray: install app bundle in `/Applications`
Date: Thu, 07 Mar 2024 19:32:18 +0000
Message-ID: <293766.rc1516717445@nixpkgs.nixlore.dev>
In-Reply-To: <293766.rc1514611316@nixpkgs.nixlore.dev>
References: <293766@nixpkgs.nixlore.dev> <293766.rc1514611316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293766#discussion_r1516717445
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

> Let's remove it. There are many other packages that only use Qt 5 despite supporting both.

:+1:.
