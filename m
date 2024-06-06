From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: debase
Date: Thu, 06 Jun 2024 00:28:40 +0000
Message-ID: <317240.c2151166490@nixpkgs.nixlore.dev>
In-Reply-To: <317240@nixpkgs.nixlore.dev>
References: <317240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317240#issuecomment-2151166490
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been playing around with packaging it.

Here's what I have so far:

```nix

{ darwin
, fetchFromGitHub
, iconv
, lib
, libgit2
, ncurses
, stdenv
, cmake
, python3
, zlib
, useNixDeps ? true
}:
stdenv.mkDerivation rec {
  pname = "debase";
  version = "2";

  src = (fetchFromGitHub {
    owner = "toasterllc";
    repo = "debase";
    rev = "v${version}";
    hash = "sha256-b1JbIwiSJxqpKiIexEZc2X0TDHxtFPcw95qCUxjFFUc=";
    fetchSubmodules = true;
    leaveDotGit = true;
  }).overrideAttrs {
    GIT_CONFIG_COUNT = 1;
    GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
    GIT_CONFIG_VALUE_0 = "git@github.com:";
  };

  patches = [
    ./debase-no-git.patch
    ./debase-no-xcrun.patch
  ] ++ lib.optionals useNixDeps [
    ./debase-no-vendored-deps.patch
  ];

  buildInputs = (if useNixDeps then [
    libgit2
    ncurses
  ] else [
    iconv
    zlib
  ]) ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.Foundation
  ];

  nativeBuildInputs = lib.optionals (!useNixDeps) [
    cmake
    python3
  ];

  dontUseCmakeConfigure = true;

  installPhase = ''
    mkdir -p $out/bin
    cp build-${if stdenv.isDarwin then "mac" else "linux"}/release/debase $out/bin
  '';

  enableParallelBuilding = true;

  makeFlags = [
    "ARCHS=${
    if stdenv.isx86_64 then
      "x86_64"
    else if stdenv.isAarch64 then
      "arm64"
    else
      abort "unsupported system: ${stdenv.system}"
    }"
  ];
}

```
[debase-no-vendored-deps.patch](https://github.com/user-attachments/files/15597974/debase-no-vendored-deps.patch)
[debase-no-xcrun.patch](https://github.com/user-attachments/files/15597976/debase-no-xcrun.patch)
[debase-no-git.patch](https://github.com/user-attachments/files/15597980/debase-no-git.patch)

This packages debase two different ways: one with debase's vendored `ncurses` and `libgit2`, and one with nix's `ncurses` and `libgit2`. The parameter `useNixDeps` switches between them.

Both versions are building and running for me on my aarch64-darwin laptop.

Using the nix deps seems better, but debase has made a few patches to its copy of ncurses that are necessary to support its drag-and-drop features. I'm looking into that now to see if there is a good way to use nix's ncurses while still supporting those features. Using nix's libgit2 just seems to be a straightforward win, though.
