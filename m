From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: unpin python311
Date: Sat, 14 Jun 2025 09:17:11 +0000
Message-ID: <412204.c2972532476@nixpkgs.nixlore.dev>
In-Reply-To: <412204@nixpkgs.nixlore.dev>
References: <412204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412204#issuecomment-2972532476
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I maintain freecad. I noticed you unpinned python on it, and i wasn't pinged (likely because too many packages).

Following problem:
The qt5 `freecad` (default) uses `shiboken2`: https://github.com/NixOS/nixpkgs/blob/ee930f9755f58096ac6e8ca94a1887e0534e2d81/pkgs/by-name/fr/freecad/package.nix#L128

This was broken for python 3.12 and was kept alive with extensive patching, making 3.12 work now. However, since https://github.com/NixOS/nixpkgs/pull/407932, it is marked broken for 3.13.

The current `staging-next` cycle sets the default `python3` -> `python313`. While i already planned on dropping qt5 support for FreeCAD, this has not yet happened. Therefore, freecad *will* be broken once the current staging cycle merges.

I also suspect freecad is not the only package of this lot depending on `shiboken2`. Those should probably be pinned to `python312` instead.
