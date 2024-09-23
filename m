From: "felipelalli" <felipelalli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support for Coldcard (Coinkite's hardware wallet) in the "electrum" package
Date: Mon, 23 Sep 2024 07:16:27 +0000
Message-ID: <343899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343899
X-GitHub-Login: felipelalli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About this package:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/electrum/default.nix

The Coldcard hardware wallet wasn't recognized initially, and it showed an error indicating that a library called "safet" was missing. To fix it, I had to use this workaround:

From the URL https://github.com/archos-safe-t/python-safet/releases/tag/v0.1.4, I downloaded the `safet-0.1.4.tar.gz` file and added the following configuration in my Nix setup:
```nix
{ config, lib, pkgs, ... }:

let
  # Define safetlib using the same Python version as Electrum
  safetlib = pkgs.python311Packages.buildPythonPackage rec {
    pname = "safetlib";
    version = "1.0.0";

    src = ./safet-0.1.4.tar.gz;

    propagatedBuildInputs = with pkgs.python311Packages; [
      click
      ecdsa
      hidapi
      libusb1
      mnemonic
      requests
      rlp
      setuptools
      wheel
    ];

    doCheck = false;
  };

  # Override Electrum to include safetlib
  electrumWithSafetlib = pkgs.electrum.overrideAttrs (oldAttrs: rec {
    propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ [ safetlib ];
  });
in
{
  services.udev.extraRules = ''
    # probably not needed:
    SUBSYSTEMS=="usb", ATTRS{idVendor}=="d13e", ATTRS{idProduct}=="cc10", GROUP="plugdev", MODE="0666"

    # required:
    # from <https://github.com/signal11/hidapi/blob/master/udev/99-hid.rules>
    KERNEL=="hidraw*", ATTRS{idVendor}=="d13e", ATTRS{idProduct}=="cc10", GROUP="plugdev", MODE="0666"
  '';

  environment.systemPackages = lib.mkMerge [
    (with pkgs; [
      electrumWithSafetlib
      libusb
      python311Packages.ckcc-protocol
      python3Full
      safetlib
      udev
    ])
  ];
}
```
I'm still new to NixOS, and I'm unsure if this is the correct approach or how I could contribute to adding this library (`safet`) to the original package. I’m also unsure if the library I found is the right one, as its lack of popularity seems odd. However, this workaround did work for me.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343899
