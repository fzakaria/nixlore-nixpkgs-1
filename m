From: "abmantis" <abmantis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee not working
Date: Sun, 21 Jan 2024 17:15:25 +0000
Message-ID: <267540.c1902699734@nixpkgs.nixlore.dev>
In-Reply-To: <267540@nixpkgs.nixlore.dev>
References: <267540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267540#issuecomment-1902699734
X-GitHub-Login: abmantis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found how to fix the "mouse" module issue: https://github.com/NixOS/nixpkgs/pull/282646
Also, in my machine I also need to set the BusID, or the card would not be found. For now, I have this overlays that works around both issues:

```nix
  nixpkgs.overlays = [
    (final: prev:
      {
        bumblebee = prev.bumblebee.override { extraNvidiaDeviceOptions = "BusID \"PCI:01:00:0\""; };
      })
    (final: prev:
      let
        xmodules = lib.concatStringsSep "," (map (x: "${x.out or x}/lib/xorg/modules") ([ pkgs.xorg.xorgserver pkgs.xorg.xf86inputmouse ]));
      in
      {
        bumblebee = prev.bumblebee.overrideAttrs (old: {
          nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.xorg.xf86inputmouse ];
          CFLAGS = [
            "-DX_MODULE_APPENDS=\\\"${xmodules}\\\""
          ];
        });
      })
  ];

```
