From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-qt: support for qt6
Date: Tue, 05 Mar 2024 07:42:59 +0000
Message-ID: <293204.rc1512268580@nixpkgs.nixlore.dev>
In-Reply-To: <293204.rc1511781818@nixpkgs.nixlore.dev>
References: <293204@nixpkgs.nixlore.dev> <293204.rc1511781818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293204#discussion_r1512268580
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35617,7 +35617,9 @@ with pkgs;
>      enableCli = false;
>    };
>    transmission_4-gtk = transmission_4.override { enableGTK3 = true; };
> -  transmission_4-qt = transmission_4.override { enableQt = true; };
> +  transmission_4-qt5 = transmission_4.override { enableQt5 = true; };
> +  transmission_4-qt6 = transmission_4.override { enableQt6 = true; };
> +  transmission_4-qt = transmission_4-qt5;

The reason is that plasma6 only landed *very* recently in unstable, so we are likely to have a number of people who are still using plasma5 and without the plasma6 themes installed, the qt6 version will look out of place. We have been carrying a few applications in both their qt5 and qt6 versions since before plasma6 landed and they all stick to qt5 by default to avoid them looking bad.
