From: "Thiago-Assis-T" <Thiago-Assis-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: statusnotifier-systray-gtk4
Date: Sun, 11 Aug 2024 22:43:31 +0000
Message-ID: <334000.c2282912996@nixpkgs.nixlore.dev>
In-Reply-To: <334000@nixpkgs.nixlore.dev>
References: <334000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334000#issuecomment-2282912996
X-GitHub-Login: Thiago-Assis-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, if it is relevant: here is the link for the patch that has this as a dependencie:
https://codeberg.org/dwl/dwl-patches/src/branch/main/patches/bar-systray

and here is how I'm applying the patches:
```nix
    dwl = (pkgs.dwl.overrideAttrs (finalAttrs: previousAttrs: {
      version = "v0.7";
      src = inputs.dwl-src;
      patches = with inputs; [
        dwl-alwayscenter-patch
        dwl-swallow-patch
        dwl-bar-patch
        #dwl-bar-systray-patch
      ];
      buildInputs = previousAttrs.buildInputs ++ [
        pkgs.wlroots_0_18
        pkgs.libdrm
        pkgs.fcft
        pkgs.pixman
        #pkgs.gtk4
        #pkgs.gtk4-layer-shell
      ];
      passthru.providedSessions = [ "dwl" ];
      postInstall = let
        dwlSession = ''
          [Desktop Entry]
          Name=dwl
          Comment=dwm for Wayland
          Exec=slstatus -s | dwl -s "dwlStart <&-"
          Type=Application
        '';
      in ''
        mkdir -p $out/share/wayland-sessions
        echo "${dwlSession}" > $out/share/wayland-sessions/dwl.desktop
      '';
    })).override { configH = ./configs/dwl.h; };

```
that is inside a `nixpkgs.config.packageOverrides = pkgs: { };`

i'm supposed to install that package in the dwl source dir...
![image](https://github.com/user-attachments/assets/0671b1bb-9f80-4300-8755-50da52dd9d8b)
 but I have no clue on how to do it... I was gonna try and package it first.

 sorry for the inconvenient ping, but I suppose you would have some relevant input on how to handle this @AndersonTorres

 I imagine that this pkg would have to be put as a dependence for dwl and dwl would have to access it as a system lib? like it does wlroots...
