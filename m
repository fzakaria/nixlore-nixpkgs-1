From: "nuko2MB" <nuko2MB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: moondeck-buddy
Date: Fri, 10 Jan 2025 13:05:54 +0000
Message-ID: <354802.c2582671893@nixpkgs.nixlore.dev>
In-Reply-To: <354802@nixpkgs.nixlore.dev>
References: <354802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354802#issuecomment-2582671893
X-GitHub-Login: nuko2MB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged this in my flake a while ago. I don't use it anymore, but it worked when I tried it. As long as you open the required port (default: 5999). The latest release (1.6.2) only builds on 24.05, upgraded dependencies broke it. This was recently fixed upstream, but there is no stable release yet.

Needs to be built with `qt6Packages.callPackage`.


```nix
{
  stdenv,
  lib,
  fetchFromGitHub,
  qt6,
  ninja,
  cmake,
  wrapQtAppsHook,
  procps,
  libXrandr,
  fuse,
  xcb-util-cursor,
  steam,
}:
let
  pname = "moondeck-buddy";
  #version = "1.6.2";
  version = "ffb52260e08f6aa354c147ffe957f323f386d737";
  src = fetchFromGitHub {
    owner = "FrogTheFrog";
    repo = "moondeck-buddy";
    #rev = "v${version}";
    rev = version;
    sha256 = "sha256-wPkMryosIltohWssVHbpBe+8WlHWJA4Tcb5AXBZGIHo=";
    fetchSubmodules = true;
  };
in
stdenv.mkDerivation {
  inherit pname version src;
  nativeBuildInputs = [
    ninja
    cmake
    wrapQtAppsHook
  ];
  buildInputs = [
    qt6.qtbase
    qt6.qthttpserver
    libXrandr
    procps
    steam
    qt6.qtwebsockets
    fuse
    xcb-util-cursor
  ];

  postPatch = ''
    substituteInPlace src/lib/os/linux/steamregistryobserver.cpp \
        --replace-fail /usr/bin/steam ${lib.getExe steam};
  '';
}
```
