From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astromenace: 1.4.2 -> 1.4.3
Date: Fri, 07 Nov 2025 21:24:23 +0000
Message-ID: <383577.c3505041128@nixpkgs.nixlore.dev>
In-Reply-To: <383577@nixpkgs.nixlore.dev>
References: <383577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383577#issuecomment-3505041128
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [AstroMenace package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/as/astromenace/package.nix) doesn't seem to install a desktop file to help finding and starting the application on a (GNOME) desktop. You can only run the game from the terminal or via `Alt`+`F2` (who does that, seriously?).

The project itself has a [desktop file](https://github.com/viewizard/astromenace/blob/v1.4.3/share/astromenace.desktop) prepared, though!

Some game packages use [copyDesktopItems](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/copy-desktop-items.sh) and create their `desktopItems` during the build process, e.g. [Xonotic](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/xonotic/default.nix#L72-L83). I have no experience with the build process, but if I read the code correctly it should be sufficient to:

1. Add `copyDesktopItems` to the `nativeBuildInputs`
2. Add `desktopItems = [ "share/astromenace.desktop" ];`
