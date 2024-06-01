From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: NetRadiant
Date: Sat, 01 Jun 2024 13:19:59 +0000
Message-ID: <306160.c2143447755@nixpkgs.nixlore.dev>
In-Reply-To: <306160@nixpkgs.nixlore.dev>
References: <306160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306160#issuecomment-2143447755
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it's helpful, I have 80% of a `package.nix` written for netradiant. It still needs a bit of work to not hardcode the extra-urls.txt (and probably to fetch not just the xonotic game pack (and also to package the mapping support files)), but this seems to indeed work, and is enough to get it *running*.

```nix
{ stdenv, fetchFromGitLab, fetchurl, pkgs }:

let
  xonoticGamepack = fetchFromGitLab {
    owner = "xonotic";
    repo = "netradiant-xonoticpack";
    rev = "6f897a4dd5faa85014bfc841cd78df11a9934996";
    hash = "sha256-w9RSzyDxv5QU4RXP82/acJjCgsVqY8Ct/pyHOvz1mmE=";
    name = "netradiant-xonoticpack";
  };

  # HACK: we really ought to be reading extra-urls here. this works for now thought.
  xonoticGamepackEntities = fetchurl {
    url = "https://gitlab.com/xonotic/xonotic-maps.pk3dir/-/raw/master/scripts/entities.ent";
    hash = "sha256-onqcEyji3tzaSvjuX8M3KC/IZJU2edCF92rlo8lgA/8=";
  };

  netRadiant = fetchFromGitLab {
    owner = "xonotic";
    repo = "netradiant";
    rev = "757a17fb340bc80cbf8a3ee576e75f56fc7a55c8";
    hash = "sha256-A6y1mFYmalR25pMP/IVicjfPyADJ7VyKR2BTDQB5wJg=";
    fetchSubmodules = true; # needed for BUILD_CRUNCH=ON
    name = "netradiant";
  };
in
stdenv.mkDerivation {
  name = "netradiant";

  srcs = [ xonoticGamepack netRadiant ];
  sourceRoot = "netradiant";

  cmakeFlags = [
    "-DGIT_VERSION=nix" # meh
      "-DDOWNLOAD_GAMEPACKS=OFF"
      "-DBUNDLE_LIBRARIES=OFF" # doesn't work for some reason
      "-DBUILD_CRUNCH=ON"
      "-DBUILD_RADIANT=ON"
      "-DBUILD_TOOLS=ON"
      "-DFHS_INSTALL=ON"
  ];

  postUnpack = ''
    mkdir -p netradiant/build/download
    cp -r --no-preserve=mode netradiant-xonoticpack netradiant/build/download/XonoticPack
    cp ${xonoticGamepackEntities} netradiant/build/download/XonoticPack/xonotic.game/data/entities.ent

    bash netradiant/gamepack-manager --name Xonotic --install -dd netradiant/build/download -id netradiant/build
  '';

  buildInputs = with pkgs; [
    pkg-config gtk2 glib libwebp libxml2 minizip
  ];

  nativeBuildInputs = with pkgs; [
    cmake subversion unzip
      python3 python311Packages.pyyaml pcre2 libGL gnome2.gtkglext
  ];

  postFixup = ''
    mkdir -p $out/share/netradiant/gamepacks
    cp -r games $out/share/netradiant/gamepacks/
    cp -r xonotic.game $out/share/netradiant/gamepacks
  '';
```
