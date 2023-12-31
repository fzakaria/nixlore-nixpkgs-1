From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: steamlink
Date: Sun, 31 Dec 2023 12:24:53 +0000
Message-ID: <277905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277905
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Here is what I have tried so far:
```nix
# Updates: https://repo.steampowered.com/steamlink/>
{ stdenv, autoPatchelfHook, fetchzip, libsForQt5, xorg, libdrm, libva, libvdpau
, SDL2 }:
stdenv.mkDerivation (self: {
  pname = "steamlink";
  version = "1.3.9.258";

  dontWrapQtApps = true;

  # autoPatchelfIgnoreMissingDeps = [ "" ];

  nativeBuildInputs = [ autoPatchelfHook ];
  buildInputs = [
    libsForQt5.qtbase
    libsForQt5.qt5.qtsvg
    xorg.libX11
    libdrm
    libva
    libvdpau
    SDL2
  ];

  src = fetchzip {
    url =
      "https://repo.steampowered.com/steamlink/${self.version}/steamlink-${self.version}.tgz";
    hash = "sha256-HHP5YuspjKRVRwcuFMi7EYLuqpjI8RGqiTOUCxqcKgc=";
  };

  installPhase = ''
    mkdir -p $out/{bin,lib}
    cp $src/bin/* -t $out/bin
    cp $src/lib/* -t $out/lib
  '';
})

```

I am stuck on:
```
steamlink: symbol lookup error: steamlink: undefined symbol: _ZN7QWidget15controllerEventEP16QControllerEvent, version Qt_5
```
Tried with and without `pkgs.libsForQt5.callPackage` and adjusting lambda arguments accordingly.


**Metadata**

* homepage URL: https://repo.steampowered.com/steamlink/
* source URL: https://repo.steampowered.com/steamlink/
* license: custom "Steam Link License" for Flathub
* platforms: Linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277905
