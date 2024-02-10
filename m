From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Sat, 10 Feb 2024 09:36:36 +0000
Message-ID: <287497.rc1485033176@nixpkgs.nixlore.dev>
In-Reply-To: <287497.rc1484395218@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.rc1484395218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1485033176
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41948,4 +41948,6 @@ with pkgs;
>    insulator2 = callPackage ../applications/misc/insulator2 {};
>  
>    animdl = python3Packages.callPackage ../applications/video/animdl { };
> +
> +  one-click-backup = qt6Packages.callPackage ../applications/backup/nis-one-click-backup { };

> Am I understanding this right?

Yep.

> But where do I tell nix to use qt6Packages.callPackage then?

`libsForQt5.callPackage` / `qt6Packages.callPackage` let you import `qtbase`, `wrapQtAppsHook` etc at the top of your derivation. Whether those are from Qt5 or Qt6 will then depend on which `callPackage` you used, letting you write your derivation somewhat Qt version-agnostic.

Since you're directly using `qt6` already, `qt6Packages.callPackage` shouldn't matter.
