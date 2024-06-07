From: "captainepoch" <captainepoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a way to add/modify devices in libratbag
Date: Fri, 07 Jun 2024 19:09:30 +0000
Message-ID: <309453.c2155374861@nixpkgs.nixlore.dev>
In-Reply-To: <309453@nixpkgs.nixlore.dev>
References: <309453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309453#issuecomment-2155374861
X-GitHub-Login: captainepoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this with my current device, which I'm trying to add to `libratbag`, and it doesn't work.

Also, the nix file of libratbag doesn't seem to work properly, as I get this error if I try to execute `ratbagctl`:
```
Traceback (most recent call last):
  File "/run/current-system/sw/bin/ratbagctl", line 40, in <module>
    from gi.repository import Gio, GLib, GObject
  File "/nix/store/czg030czd0sc7vmwjf71afhd9zskf5n2-python3-3.11.9-env/lib/python3.11/site-packages/gi/importer.py", line 133, in create_module
    raise ImportError('cannot import name %s, '
ImportError: cannot import name Gio, introspection typelib not found
```
I'm trying to compile it from master as this:
```
{ config, lib, pkgs, ... }:

let
  libratbag = pkgs.libratbag.overrideAttrs (oldAttrs: {
    version = "1c9662043f4a11af26537e394bbd90e38994066a";
    src = pkgs.fetchFromGitHub {
      owner = "libratbag";
      repo = "libratbag";
      rev = "1c9662043f4a11af26537e394bbd90e38994066a";
      sha256 = "sha256-IpN97PPn9p1y+cAh9qJAi5f4zzOlm6bjCxRrUTSXNqM=";
    };
  });

  piper = pkgs.piper.overrideAttrs (oldAttrs: {
    version = "efa2712fcbc4ac1e9e9d1a7a85334c2a5dc9bab4";
    src = pkgs.fetchFromGitHub {
      owner = "libratbag";
      repo = "piper";
      rev = "efa2712fcbc4ac1e9e9d1a7a85334c2a5dc9bab4";
      sha256 = "0jsvfy0ihdcgnqljfgs41lys1nlz18qvsa0a8ndx3pyr41f8w8wf";
    };
  });
in {
  environment.systemPackages = with pkgs; [
    libratbag
    piper
    usbutils
    (pkgs.writeTextDir "share/libratbag/steelseries-prime.device" ''
      # G102, G103 and G203 (USB)
      [Device]
      Name=SteelSeries Prime
      DeviceMatch=usb:1038:182e
      Driver=steelseries
      DeviceType=mouse

      [Driver/steelseries]
      DeviceVersion=1
      Buttons=6
      Leds=1
      DpiList=100:18000@100
      MacroLength=0
    '')
  ];

  services.dbus.packages = [ pkgs.libratbag ];
  services.ratbagd = { enable = true; };
}
```
