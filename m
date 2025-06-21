From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ut1999: fails to launch with "Failed to enter Entry"
Date: Sat, 21 Jun 2025 02:39:23 +0000
Message-ID: <418080.c2993266398@nixpkgs.nixlore.dev>
In-Reply-To: <418080@nixpkgs.nixlore.dev>
References: <418080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418080#issuecomment-2993266398
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used the `496e-rc8` patch instead of what is packaged in nixpkgs, and this error doesn't happen as long as you `rm -rf ~/.utpg` afterwards. For example

To try it you can remove that directory and run `nix run --impure --expr 'let pkgs = (import (builtins.getFlake "github:nixos/nixpkgs/nixos-unstable") { config.allowUnfree = true; }); in pkgs.ut1999.overrideAttrs { src = pkgs.fetchurl { url = "https://github.com/OldUnreal/UnrealTournamentPatches/releases/download/v469e-rc8/OldUnreal-UTPatch469e-Linux-amd64.tar.bz2"; hash = "sha256-VR4Ldb2LVqO/6kIZINLyndaxf1qzmB1xJrzZHAaoOU0="; }; }'`
