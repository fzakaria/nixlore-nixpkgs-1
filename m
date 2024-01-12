From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swayosd: New version isn't backwards compatible and doesn't work out of the box
Date: Fri, 12 Jan 2024 08:41:50 +0000
Message-ID: <280041.c1888664495@nixpkgs.nixlore.dev>
In-Reply-To: <280041@nixpkgs.nixlore.dev>
References: <280041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280041#issuecomment-1888664495
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed you're right, running `exec swayosd-server` does start the server and after that running `swayosd-client --output-volume=raise` works. Thanks very much!

To recap, this is what changed in my sway config.nix:
```nix
{pkgs, lib, ...}: let
  swayosd = lib.getExe' pkgs.swayosd "swayosd-client";
in {
  ...

  config = {
    startup = [
      ...
      {command = lib.getExe' pkgs.swayosd "swayosd-server";}
    ];

    keybindings = {
      "XF86AudioRaiseVolume" = "exec ${swayosd} --output-volume raise";
      "XF86AudioLowerVolume" = "exec ${swayosd} --output-volume lower";
      "XF86AudioMute" = "exec ${swayosd} --output-volume mute-toggle";
    };
  };
}
```
