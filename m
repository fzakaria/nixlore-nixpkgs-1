From: "Worble" <Worble@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma6 lock-screen: virtual keyboard not working
Date: Mon, 03 Feb 2025 23:27:18 +0000
Message-ID: <303526.c2632406493@nixpkgs.nixlore.dev>
In-Reply-To: <303526@nixpkgs.nixlore.dev>
References: <303526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303526#issuecomment-2632406493
X-GitHub-Login: Worble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this issue by changing the Compositor Command to launch `kwin_wayland` with `--inputmethod maliit-keyboard` which I took from the arch wiki https://wiki.archlinux.org/title/SDDM#Virtual_keyboards
Judging from the wiki, `qt6-virtualkeyboard` should also work if you don't want to install `maliit-keyboard`

e.g
```nix
{ pkgs, lib, ... }:

let
  kwin = lib.concatStringsSep " " [
    "${lib.getBin pkgs.kdePackages.kwin}/bin/kwin_wayland"
    "--no-global-shortcuts"
    "--no-kactivities"
    "--no-lockscreen"
    "--locale1"
    "--inputmethod maliit-keyboard"
  ];
in
{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    settings = {
      Wayland = {
        CompositorCommand = kwin;
      };
    };
  };
}
```

Is this something missing from the sddm module? I'm new to nix but would be happy to try make a PR so that sddm passes `qt6-virtualkeyboard`, or optionally `maliit-keyboard` if it's installed, to `kwin_wayland`
