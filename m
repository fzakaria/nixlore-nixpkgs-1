From: "MSameerAbbas" <MSameerAbbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: File associations do not work on window managers other than Plasma 6
Date: Fri, 31 Jul 2026 21:36:16 +0000
Message-ID: <409986.c5147676633@nixpkgs.nixlore.dev>
In-Reply-To: <409986@nixpkgs.nixlore.dev>
References: <409986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409986#issuecomment-5147676633
X-GitHub-Login: MSameerAbbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is less bloated fix [qweered/hyprnixos@d53c18b](https://github.com/qweered/hyprnixos/commit/d53c18bdf51838b8268de282d25bdfc1bbfcdf39), one file instead of whole plasma

Nice idea. Avoiding a runtime dep on all of `plasma-workspace` for one menu file makes sense.

That being said though, a downside of vendoring `./dolphin.menu` in your repo is divergence. If upstream changes the menu, your local copy can silently go stale.

You can get both benefits (no handwritten copy, no fat runtime closure) by copying the upstream file at build time:

```nix
# Fix Dolphin file associations on non-Plasma WMs
# https://github.com/NixOS/nixpkgs/issues/409986
# https://wiki.nixos.org/wiki/Dolphin
environment.etc."xdg/menus/applications.menu".source =
  pkgs.runCommand "applications.menu" { } ''
    cp ${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu $out
  '';
