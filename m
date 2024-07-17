From: "L1Z3" <L1Z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: easytether
Date: Wed, 17 Jul 2024 19:11:27 +0000
Message-ID: <327996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327996
X-GitHub-Login: L1Z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Driver for the EasyTether Android app, which allows sharing an internet connection from Android to PC without additional tethering fees.

**Metadata**

* homepage URL: http://www.mobile-stream.com/easytether/drivers.html
* source URL: N/A
* license: proprietary
* platforms: linux, darwin

I tried my hand at packaging it myself, but I am new to Nix and so could not get it working. Upon trying to run any of the binaries, it prints `_easytether: unknown` and fails to run. Below is my attempt to package it if anyone wants to build upon it.

  First pass packaging attempt```nix
  {
    stdenv,
    lib,
    fetchzip,
    autoPatchelfHook,
    openssl_1_1,
    bluez,
  }:
  stdenv.mkDerivation rec {
    pname = "easytether";
    version = "0.8.9";

    src = fetchzip {
      url = "http://www.mobile-stream.com/beta/arch/${pname}-${version}-1-x86_64.pkg.tar.xz";
      sha256 = "sha256-3dL5tNxa1hou0SunXOcf0Wkh//hNfzbuI2Dnmk/ibns=";
      stripRoot = false;
    };

    nativeBuildInputs = [
      autoPatchelfHook
    ];

    buildInputs = [
      openssl_1_1
      bluez
    ];

    runtimeInputs = [openssl_1_1];

    installPhase = ''
      runHook preInstall

      mkdir -p "$out/bin"
      mkdir -p "$out/lib"
      install -m755 -D usr/bin/${pname}-usb $out/bin/${pname}-usb
      install -m755 -D usr/bin/${pname}-bluetooth $out/bin/${pname}-bluetooth
      install -m755 -D usr/bin/${pname}-local $out/bin/${pname}-local

      cp -r usr/lib/* "$out/lib"

      runHook postInstall
    '';

    extraInstallCommands = ''
      install -m 444 \
        -D usr/lib/99-easytether-usb.rules \
        -t $out/lib/udev/rules.d
    '';

    meta = with lib; {
      description = "Program to share internet connection from Android to PC";
      homepage = "http://www.mobile-stream.com/easytether";
      # license = with licenses; [ ... ];
      # platforms = platforms.linux;
      # maintainers = with maintainers; [ ... ];
    };
  }
  ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327996
