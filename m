From: "adibozzhanov" <adibozzhanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Mon, 17 Feb 2025 00:00:20 +0000
Message-ID: <327982.c2661687992@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2661687992
X-GitHub-Login: adibozzhanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for those who just want to have a zen browser running while this is all being figured out. I've made a simple nix module that will just download an AppImage and add a desktop file.  
```nix

{ lib, config, ...}:
with lib;
let
  logoPath = ./logo.png;
  src = builtins.fetchurl {
    url = "https://github.com/zen-browser/desktop/releases/latest/download/zen-x86_64.AppImage";
    sha256 = "16k37ngl4qpqwwj6f9q8jpn20pk8887q8zc0l7qivshmhfib36qq";
  };
in
{
  options = {
    bzv.zen-browser.enable = mkEnableOption "Enable zen browser app image";
  };

  config = mkIf config.bzv.zen-browser.enable {
    xdg.desktopEntries = {
      ZenBrowser = {
        name = "Zen Browser";
        genericName = "Zen";
        exec = "appimage-run ${src}";
        terminal = false;
        icon = logoPath;
      };
    };
  };
}
```
You will need to download the logo on your own.

edit: use the comment below instead.
