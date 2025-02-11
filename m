From: "marsiwiec" <marsiwiec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] positron-bin: 2024.11.0-116 -> 2025.02.0-137
Date: Tue, 11 Feb 2025 10:52:24 +0000
Message-ID: <373551.c2650447450@nixpkgs.nixlore.dev>
In-Reply-To: <373551@nixpkgs.nixlore.dev>
References: <373551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373551#issuecomment-2650447450
X-GitHub-Login: marsiwiec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I tried to overlay this PR on top of nixos-unstable but I get this error when switching: 
`> cp: cannot stat 'usr/share/pixmaps': No such file or directory`

I am not well-versed in nix (learning!) so I would be grateful for any pointers. Or is this a NixOS-specific problem?

EDIT: this is the relevant config I wrote:
```
{ lib, config, pkgs, ... }:
{
  options = {
    positron.enable = lib.mkEnableOption "positron IDE";
  };
  config = lib.mkIf config.positron.enable {
    nixpkgs.overlays = [
      (final: prev: {
        positron-bin = prev.positron-bin.overrideAttrs (old: {
          src = builtins.fetchGit {
            url = "https://github.com/NixOS/nixpkgs";
            ref = "pull/373551/head";
            rev = "5a3a76a43d9827acf2d9bd19b2cbe44a9750cdaf";
          };
        });
      })
    ];
    home.packages = with pkgs; [
      positron-bin
    ];
  };
}

```
