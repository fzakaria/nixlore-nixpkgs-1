From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent-enhanced: 4.6.7.10 -> 5.0.2.10; add nox variant
Date: Mon, 25 Nov 2024 08:15:33 +0000
Message-ID: <358112.rc1856054030@nixpkgs.nixlore.dev>
In-Reply-To: <358112.rc1855451701@nixpkgs.nixlore.dev>
References: <358112@nixpkgs.nixlore.dev> <358112.rc1855451701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358112#discussion_r1856054030
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15462,6 +15462,8 @@ with pkgs;
>    };
>    qbittorrent-nox = qbittorrent.override { guiSupport = false; };
>  
> +  qbittorrent-enhanced-nox = callPackage ../by-name/qb/qbittorrent-enhanced/package.nix { guiSupport = false; };

Does `.override` work on `package.nix`? since this package is different from the above (qbittorrent-nox) which is a `default.nix`
https://github.com/NixOS/nixpkgs/pull/358115#issuecomment-2495159106

Also, can the name of the binary be overridden as well? since even tho the application is qbittorrent-enhanced, the binary is just qbittorrent, making it fail on macos.
Should I change the name from postInstall and mainProgram to just qbittorrent?
