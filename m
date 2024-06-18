From: "EBADBEEF" <EBADBEEF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Orca Slicer Beta [v2.1.0-beta]
Date: Tue, 18 Jun 2024 04:02:54 +0000
Message-ID: <318386.c2174942473@nixpkgs.nixlore.dev>
In-Reply-To: <318386@nixpkgs.nixlore.dev>
References: <318386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318386#issuecomment-2174942473
X-GitHub-Login: EBADBEEF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone else finds it useful, I use the released appimage binary. Building this program from source is pretty challenging, using cmake ExternalProject_Add to fetch a lot of deps from URLs.

Here is my nix file for the appimage:
```
{ lib , stdenv , fetchurl , appimageTools
, webkitgtk
}:
let
  version = "2.1.0-beta";
in appimageTools.wrapType2 {
  pname = "orca-slicer";
  inherit version;

  src = fetchurl {
    url = "https://github.com/SoftFever/OrcaSlicer/releases/download/v${version}/OrcaSlicer_Linux_V${version}.AppImage";
    hash = "sha256-fkpd+jiotd3P5BycyE/GO5jN2eNlE7s2sB8sbjAjgjY=";
  };

  extraPkgs = pkgs: with pkgs; [ webkitgtk ];

  profile = ''
    export GST_PLUGIN_SYSTEM_PATH_1_0=/usr/lib/gstreamer-1.0
  '';
}
```
