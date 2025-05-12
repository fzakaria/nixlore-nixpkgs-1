From: "leguteape" <leguteape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: wuimg
Date: Mon, 12 May 2025 01:11:18 +0000
Message-ID: <405934.c2870447597@nixpkgs.nixlore.dev>
In-Reply-To: <405934@nixpkgs.nixlore.dev>
References: <405934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405934#issuecomment-2870447597
X-GitHub-Login: leguteape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I tried to make an overlay for this and managed to fix many of the build and dependency issues. However, there is an error during linking (seemingly related to the `icu` package) that I can't seem to get past and would appreciate any help in solving it.

**Overlay**

```nix
wuimg = prev.stdenv.mkDerivation {
  pname = "wuimg";
  version = "unstable-2025-05-04";

  src = prev.fetchFromGitea {
    domain = "codeberg.org";
    owner = "kaleido";
    repo = "wuimg";
    rev = "ccfb85ded2b9f375b3a97f289239a10a06082719";
    hash = "sha256-3pWKqQGFwAuQNGACrsgoa8CB4f2X/lukfq5NYNVPEf4=";
  };

  postPatch = ''
    substituteInPlace src/meson.build \
      --replace-fail "/usr/share/wayland-protocols" \
      "${final.wayland-protocols}/share/wayland-protocols"
  '';

  mesonFlags = [
    "-Dflif=disabled"
    "-Dwindow_glfw=disabled"
  ];

  strictDeps = true;

  nativeBuildInputs = with final; [
    meson
    ninja
    pkg-config
    python3
    wayland-scanner
  ];

  buildInputs = with final; [
    # Minimum
    libarchive
    libepoxy
    exiv2
    icu
    lcms
    libuchardet

    # Wayland
    wayland
    libGL
    libxkbcommon
    wayland-protocols

    # DRM/KMS
    libdrm
    libgbm

    # Image decoding
    zlib
    libavif
    giflib
    libheif
    jbigkit
    jbig2dec
    libjpeg
    openjpeg
    charls
    libjxl
    lerc
    libpng
    libraw
    librsvg
    libtiff
    libwebp
  ];
};

meta = {
  description = "Minimalistic but not barebones image viewer";
  homepage = "https://codeberg.org/kaleido/wuimg";
  platforms = lib.platforms.linux;
  mainProgram = "wu";
  longDescription = ''
    wu is a minimalistic but not barebones image viewer. It aims for comfort,
    speed, accurate color rendering, and format documentation/preservation.

    wu is meant as a terminal companion, so launching from one is recommended.
  '';
};
```

**Build Logs with the Error**

[wuimg-unstable-22-05-04.log](https://github.com/user-attachments/files/20152618/wuimg-unstable-22-05-04.log)

`ld` apparently cannot find the symbol `ucnv_getMaxCharSize_76` which seems to be from the `icu` lib. I checked the `icu`docs plus header files and found the `ucnv_getMaxCharSize` function but the suffix `_76` (which seems to be the version number and changes with the version of the `icu` package used) was nowhere to be seen. I also checked a few other nix expressions with `icu` as a dependency and found nothing out of the ordinary. Am I missing something?
