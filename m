From: "a1ois" <a1ois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: edb 1.4.0 -> 1.5.0
Date: Wed, 30 Oct 2024 01:27:44 +0000
Message-ID: <352247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352247
X-GitHub-Login: a1ois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{ pkgs ? import <nixpkgs> { } }:

pkgs.stdenv.mkDerivation {
  pname = "edb";
  version = "1.5.0";

  src = pkgs.fetchurl {
    url = "https://github.com/eteran/edb-debugger/releases/download/1.5.0/edb-debugger-1.5.0.tgz";
    hash = "sha256-BDgkhaYOtYX336cpk+4t0nU1ZFVqSrv9dH7ESAmgrQw=";
  };

  nativeBuildInputs = [
    pkgs.cmake
    pkgs.pkg-config
    pkgs.gcc
  ];

  buildInputs = [
    pkgs.graphviz
    pkgs.capstone
    pkgs.libsForQt5.full
    pkgs.qtcreator
    # pkgs.xorg.libxcb
    # pkgs.xorg.xcbutil
  ];

  meta = with pkgs.lib; {
    description = "Cross platform AArch32/x86/x86-64 debugger";
    license = licenses.gpl3;
    platforms = platforms.linux;
  };
}

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352247
