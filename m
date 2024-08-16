From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Fri, 16 Aug 2024 22:11:50 +0000
Message-ID: <334984.c2294376606@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#issuecomment-2294376606
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am no expert, however a while ago I made a derivation for wallpaper-engine that worked. It has ugly hacks that are probably not needed anymore, but anyway, it could be helpful for dependency list issue (that `full` in extraBuildInputs):
```Nix
{
  stdenv,
  fetchFromGitHub,
  cmake,
  extra-cmake-modules,
  pkg-config,
  plasma5support,
  plasma-workspace,
  kdeclarative,
  gst_all_1,
  qtdeclarative,
  qtwebsockets,
  qtwebchannel,
  qtwebengine,
  qtmultimedia,
  qtbase,
  qt5compat,
  mpv,
  lz4,
  glslang,
  vulkan-headers,
  vulkan-loader,
  vulkan-tools,
}:
stdenv.mkDerivation rec {
  name = "wallpaper-engine-kde";

  src = fetchFromGitHub {
    owner = "catsout";
    repo = "wallpaper-engine-kde-plugin";
    rev = "1e604105c586c7938c5b2c19e3dc8677b2eb4bb4";
    sha256 = "sha256-bKGQxyS8gUi+37lODLVHphMoQwLKZt/hpSjR5MN+5GA=";
    fetchSubmodules = true;
  };

  cmakeFlags = [
    "-DQt6_DIR=${qtbase}/lib/cmake/Qt6"
    "-DUSE_PLASMAPKG=OFF"
    "-DQT_MAJOR_VERSION=6"
    "-DBUILD_QML=ON"
    "-DSPIRV_REFLECT_STATIC_LIB=ON"
    "-DCMAKE_BUILD_TYPE=None"
  ];
  dontWrapQtApps = true;
  nativeBuildInputs = [cmake extra-cmake-modules pkg-config];
  buildInputs = [
    plasma5support
    plasma-workspace
    kdeclarative
    gst_all_1.gst-libav
    qtdeclarative
    qtwebsockets
    qtwebchannel
    qtwebengine
    qtmultimedia
    qtbase
    qt5compat
    mpv
    vulkan-headers
    vulkan-loader
    vulkan-tools
    lz4
    glslang
  ];

  postPatch = ''
    substituteInPlace plugin/contents/ui/Pyext.qml \
      --replace-fail '/usr/share/$EXT' "$out/share/\$EXT"
  '';
}
```
I've tried to find a workaround for these (and python-websockets) being required in `systemPackages`:
```
qtmultimedia
qtwebchannel
qtwebengine
qtwebsockets
```
But sadly, all attempts have failed. I am not sure how kde plasma finds dependencies of its plugins, there should be some way other than making deps globally visible.
