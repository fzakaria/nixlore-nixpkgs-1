From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whatsie: init at 4.15.5
Date: Sat, 10 Aug 2024 18:06:29 +0000
Message-ID: <333700.rc1712683380@nixpkgs.nixlore.dev>
In-Reply-To: <333700.rc1712658938@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev> <333700.rc1712658938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700#discussion_r1712683380
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19303,6 +19303,8 @@ with pkgs;
>  
>    whatsapp-for-linux = callPackage ../applications/networking/instant-messengers/whatsapp-for-linux { };
>  
> +  whatsie = libsForQt5.callPackage ../applications/networking/instant-messengers/whatsie { };

A long time ago, `libsForQt5.callPackage` was used to package qt5 libraries and related programs, so that those libraries could be encapsulated in a "namespace".
However it is not without its problems.

This way, I would suggest you to write this expression without `libsForQt5`.

The drawback is that the QT5 dependencies will need to be reworked. Instead of  passing (say) `wrapQtAppsHook` and `qtbase`, you would write them as `qt5.wrapQtAppsHook` and `qt5.qtbase`  inside the default.nix file.
