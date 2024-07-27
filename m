From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex-bin: init at 1.35.4
Date: Sat, 27 Jul 2024 00:36:38 +0000
Message-ID: <330284.c2253678286@nixpkgs.nixlore.dev>
In-Reply-To: <330284@nixpkgs.nixlore.dev>
References: <330284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330284#issuecomment-2253678286
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please find below my take on a source package for ImHex, based on your amazing work, @pcasaretto. While it does not yet succeed, it may provide some help to continue.

Currently building this fails with:
```
       > warning: cannot resolve item '/usr/lib/libSystem.B.dylib'
       >
       >   possible problems:
       >     need more directories?
       >     need to use InstallRequiredSystemLibraries?
       >     run in install tree instead of build tree?
       >
       > CMake Error at /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6/share/cmake-3.29/Modules/BundleUtilities.cmake:458 (message):
       >   otool -l failed: 1
       >
       >
       >   /nix/store/y627qxz7qhscidi7c0r2lzzcd0pwg71z-cctools-binutils-darwin-973.0.1/bin/otool:
       >   error: '/usr/lib/libSystem.B.dylib': No such file or directory
```
 👉  `pkgs/by-name/im/imhex/package.nix`
Note that the package is written, so that the `imhex = …` entry in `pkgs/top-level/all-packages.nix` can be deleted.
```nix
{ lib
, stdenv
, cmake
, darwin
, llvmPackages_17
, fetchFromGitHub
, mbedtls
, gtk3
, pkg-config
, capstone
, dbus
, libGLU
, glfw3
, file
, perl
, python3
, jansson
, curl
, fmt_8
, nlohmann_json
, yara
}:

let
  llvmPackages = llvmPackages_17;
  stdenv' = if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
  version = "1.35.4";
  patterns_version = "1.35.4";

  patterns_src = fetchFromGitHub {
    owner = "WerWolv";
    repo = "ImHex-Patterns";
    rev = "ImHex-v${patterns_version}";
    hash = "sha256-5a6aFT8R8vMzPS+Y+fcDV5+olhioEpLjdMqa7qOyGsw=";
  };

in
stdenv'.mkDerivation (finalAttrs: {
  pname = "imhex";
  inherit version;

  src = fetchFromGitHub {
    fetchSubmodules = true;
    owner = "WerWolv";
    repo = "imhex";
    rev = "v${finalAttrs.version}";
    hash = "sha256-6QpmFkSMQpGlEzo7BHZn20c+q8CTDUB4yO87wMU5JT4=";
  };

  nativeBuildInputs = [ cmake llvmPackages.llvm python3 perl pkg-config ];

  buildInputs = [
    capstone
    curl
    dbus
    file
    fmt_8
    glfw3
    gtk3
    jansson
    libGLU
    mbedtls
    nlohmann_json
    yara
  ] ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk_11_0.frameworks.UniformTypeIdentifiers
  ];

  cmakeFlags = [
    (lib.cmakeBool "IMHEX_OFFLINE_BUILD" true)
    (lib.cmakeBool "IMHEX_COMPRESS_DEBUG_INFO" false) # avoids error: cannot compress debug sections (zstd not enabled)
    (lib.cmakeBool "IMHEX_GENERATE_PACKAGE" stdenv.isDarwin or stdenv.isWindows)
    (lib.cmakeBool "USE_SYSTEM_CAPSTONE" true)
    (lib.cmakeBool "USE_SYSTEM_CURL" true)
    (lib.cmakeBool "USE_SYSTEM_FMT" true)
    (lib.cmakeBool "USE_SYSTEM_LLVM" true)
    (lib.cmakeBool "USE_SYSTEM_NLOHMANN_JSON" true)
    (lib.cmakeBool "USE_SYSTEM_YARA" true)
  ];

  postInstall = ''
    mkdir -p $out/share/imhex
    cp -aR ${patterns_src}/{constants,encodings,includes,magic,patterns} $out/share/imhex
    find $out/share/imhex -name '*_schema.json' -exec rm {} \;
  '';

  meta = with lib; {
    description = "Hex Editor for Reverse Engineers, Programmers";
    homepage = "https://github.com/WerWolv/ImHex";
    license = with licenses; [ gpl2Only ];
    maintainers = with maintainers; [ kashw2 cafkafk ];
    platforms = platforms.linux ++ platforms.darwin;
  };
})
```
