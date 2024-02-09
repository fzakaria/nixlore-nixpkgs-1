From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Fri, 09 Feb 2024 14:27:29 +0000
Message-ID: <287497.rc1484395218@nixpkgs.nixlore.dev>
In-Reply-To: <287497.r1872495616@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.r1872495616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1484395218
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

New packages should use the [`/pkgs/by-name`](https://github.com/NixOS/nixpkgs/blob/2565ab7b53ae6966bd08e68203a89645961849b3/pkgs/by-name/README.md) system instead of the old `all-packages.nix` one, unless they meet specific criteria that make them unsuitable for the former. Please move the package, and drop the `all-packages.nix` entry.
