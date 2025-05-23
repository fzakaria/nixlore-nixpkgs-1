From: "Treeways" <Treeways@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: File associations do not work on window managers other than Plasma 6
Date: Fri, 23 May 2025 02:17:13 +0000
Message-ID: <409986.c2903065247@nixpkgs.nixlore.dev>
In-Reply-To: <409986@nixpkgs.nixlore.dev>
References: <409986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409986#issuecomment-2903065247
X-GitHub-Login: Treeways
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An okay temporary workaround would be to softlink `plasma-applications.menu -> applications.menu` (courtesy of a fix from [KDE Discuss](https://discuss.kde.org/t/dolphin-doesnt-show-a-single-app-in-the-open-with-menu/14799/12), and @TLATER on Discourse):
```nix
environment.systemPackages = let
  # I wish there was a `pkgs.mapLink` or something to do this
  application-menu = pkgs.runCommandLocal "xdg-application-menu" { } ''
    mkdir -p $out/etc/xdg/menus/
    ln -s ${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu $out/etc/xdg/menus/applications.menu
  '';
in [
  application-menu
]
```
However, things don't look exactly the same as they would on Plasma 6.
(Top: Dolphin using workaround in Niri WM; bottom: Dolphin in Plasma 6)

https://github.com/user-attachments/assets/41a2289c-ec5e-4fec-b8f9-c35512823ee1

https://github.com/user-attachments/assets/b8c18bb5-dc39-4cc0-a5d7-ceebc294e541

I suspect that Plasma 6’s Dolphin notices the category of file, and renders bigger icons accordingly based on items in the category.
