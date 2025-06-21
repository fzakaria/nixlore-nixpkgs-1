From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ut1999: fails to launch with "Failed to enter Entry"
Date: Sat, 21 Jun 2025 09:10:12 +0000
Message-ID: <418080.c2993476595@nixpkgs.nixlore.dev>
In-Reply-To: <418080@nixpkgs.nixlore.dev>
References: <418080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418080#issuecomment-2993476595
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added to my configuration.nix
```nix
environment.systemPackages = [
  (ut1999.overrideAttrs {
    src = pkgs.fetchurl {
      url = "https://github.com/OldUnreal/UnrealTournamentPatches/releases/download/v469e-rc8/OldUnreal-UTPatch469e-Linux-amd64.tar.bz2";
      hash = "sha256-VR4Ldb2LVqO/6kIZINLyndaxf1qzmB1xJrzZHAaoOU0=";
    };
  })
]
```
which is literally the same as the snippet MatthewCroughan provided above and it works now. I think I'd open a PR.
