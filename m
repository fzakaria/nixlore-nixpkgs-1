From: "leguteape" <leguteape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: wuimg
Date: Mon, 12 May 2025 15:47:46 +0000
Message-ID: <405934.c2873090483@nixpkgs.nixlore.dev>
In-Reply-To: <405934@nixpkgs.nixlore.dev>
References: <405934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405934#issuecomment-2873090483
X-GitHub-Login: leguteape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the final overlay I came up with after incorporating feedback:

```nix
flif = prev.stdenv.mkDerivation (finalAttrs: {
  pname = "flif";
  version = "0.4";

  src = prev.fetchFromGitHub {
    owner = "FLIF-hub";
    repo = "FLIF";
    tag = "v${finalAttrs.version}";
    hash = "sha256-S2RYno5u50jCgu412yMeXxUoyQzeaCqr8U13XC43y8o=";
  };

  postUnpack = ''
    sourceRoot=''${sourceRoot}/src
    echo Source root reset to ''${sourceRoot}
  '';

  nativeBuildInputs = [final.pkg-config];
  buildInputs = [final.libpng];

  installPhase = ''
    runHook preInstall

    make install PREFIX=$out
    make install-dev PREFIX=$out

    runHook postInstall
  '';

  outputs = [
    "out"
    "dev"
    "man"
  ];

  meta = with lib; {
    description = "Free Lossless Image Format";
    homepage = "https://flif.info";
    license = licenses.lgpl3Plus;
    mainProgram = "flif";
    platforms = platforms.unix;
    longDescription = ''
      A novel lossless image format which outperforms PNG,
      lossless WebP, lossless BPG, lossless JPEG2000,
      and lossless JPEG XR in terms of compression ratio.
    '';
  };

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

  patches = [./fix_icu_uc_dependency.patch];
  postPatch = ''
    substituteInPlace src/meson.build \
      --replace-fail "/usr/share/wayland-protocols" \
      "${final.wayland-protocols}/share/wayland-protocols"
  '';

  mesonFlags = ["-Dwindow_glfw=disabled"];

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
    flif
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

The `fix_icu_uc_dependency.patch` is identical to the one suggested by @langsjo.

While this works for my use case, packaging `wuimg` and `flif` properly (and merging to `nixpkgs`) would probably require some more work (maybe a few args to enable/disable optional features like extra image formats and X11 support). `flif` also seems to be available for `darwin` but I cannot test `darwin` builds as I do not own a Mac.

I would also greatly appreciate any other suggestions/pointers.
