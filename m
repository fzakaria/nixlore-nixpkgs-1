From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] SDL2_mixer: migrate to by-name
Date: Wed, 01 May 2024 20:50:28 +0000
Message-ID: <308362.patch.c0ad46e480df@nixpkgs.nixlore.dev>
In-Reply-To: <308362@nixpkgs.nixlore.dev>
References: <308362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308362/commits/c0ad46e480df160c0c51dcf2cc02ba40b730e99c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_mixer/package.nix        | 82 +++++++++++++++++++
 .../libraries/SDL2_mixer/default.nix          | 82 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 82 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/sd/SDL2_mixer/package.nix
 delete mode 100644 pkgs/development/libraries/SDL2_mixer/default.nix

diff --git a/pkgs/by-name/sd/SDL2_mixer/package.nix b/pkgs/by-name/sd/SDL2_mixer/package.nix
new file mode 100644
index 000000000000..c271614d8f5f
--- /dev/null
+++ b/pkgs/by-name/sd/SDL2_mixer/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  SDL2,
+  darwin,
+  fetchFromGitHub,
+  flac,
+  fluidsynth,
+  libmodplug,
+  libogg,
+  libvorbis,
+  mpg123,
+  opusfile,
+  pkg-config,
+  smpeg2,
+  stdenv,
+  timidity,
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit AudioToolbox;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "SDL2_mixer";
+  version = "2.8.0";
+
+  src = fetchFromGitHub {
+    owner = "libsdl-org";
+    repo = "SDL_mixer";
+    rev = "release-${finalAttrs.version}";
+    hash = "sha256-jLKawxnwP5dJglUhgHfWgmKh27i32Rr4LcJQdpXasco=";
+  };
+
+  nativeBuildInputs = [
+    SDL2
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    AudioToolbox
+    AudioUnit
+    CoreServices
+  ];
+
+  propagatedBuildInputs = [
+    SDL2
+    flac
+    fluidsynth
+    libmodplug
+    libogg
+    libvorbis
+    mpg123
+    opusfile
+    smpeg2
+    # MIDI patterns
+    timidity
+  ];
+
+  outputs = [ "out" "dev" ];
+
+  strictDeps = true;
+
+  configureFlags = [
+   (lib.enableFeature false "music-ogg-shared")
+   (lib.enableFeature false "music-flac-shared")
+   (lib.enableFeature false "music-mod-modplug-shared")
+   (lib.enableFeature false "music-mp3-mpg123-shared")
+   (lib.enableFeature false "music-opus-shared")
+   (lib.enableFeature false "music-midi-fluidsynth-shared")
+   (lib.enableFeature (!stdenv.isDarwin) "sdltest")
+   (lib.enableFeature (!stdenv.isDarwin) "smpegtest")
+   # override default path to allow MIDI files to be played
+   (lib.withFeatureAs true "timidity-cfg" "${timidity}/share/timidity/timidity.cfg")
+  ];
+
+  meta = {
+    homepage = "https://github.com/libsdl-org/SDL_mixer";
+    description = "SDL multi-channel audio mixer library";
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/SDL2_mixer/default.nix b/pkgs/development/libraries/SDL2_mixer/default.nix
deleted file mode 100644
index c271614d8f5f..000000000000
--- a/pkgs/development/libraries/SDL2_mixer/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  SDL2,
-  darwin,
-  fetchFromGitHub,
-  flac,
-  fluidsynth,
-  libmodplug,
-  libogg,
-  libvorbis,
-  mpg123,
-  opusfile,
-  pkg-config,
-  smpeg2,
-  stdenv,
-  timidity,
-}:
-
-let
-  inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit AudioToolbox;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "SDL2_mixer";
-  version = "2.8.0";
-
-  src = fetchFromGitHub {
-    owner = "libsdl-org";
-    repo = "SDL_mixer";
-    rev = "release-${finalAttrs.version}";
-    hash = "sha256-jLKawxnwP5dJglUhgHfWgmKh27i32Rr4LcJQdpXasco=";
-  };
-
-  nativeBuildInputs = [
-    SDL2
-    pkg-config
-  ];
-
-  buildInputs = lib.optionals stdenv.isDarwin [
-    AudioToolbox
-    AudioUnit
-    CoreServices
-  ];
-
-  propagatedBuildInputs = [
-    SDL2
-    flac
-    fluidsynth
-    libmodplug
-    libogg
-    libvorbis
-    mpg123
-    opusfile
-    smpeg2
-    # MIDI patterns
-    timidity
-  ];
-
-  outputs = [ "out" "dev" ];
-
-  strictDeps = true;
-
-  configureFlags = [
-   (lib.enableFeature false "music-ogg-shared")
-   (lib.enableFeature false "music-flac-shared")
-   (lib.enableFeature false "music-mod-modplug-shared")
-   (lib.enableFeature false "music-mp3-mpg123-shared")
-   (lib.enableFeature false "music-opus-shared")
-   (lib.enableFeature false "music-midi-fluidsynth-shared")
-   (lib.enableFeature (!stdenv.isDarwin) "sdltest")
-   (lib.enableFeature (!stdenv.isDarwin) "smpegtest")
-   # override default path to allow MIDI files to be played
-   (lib.withFeatureAs true "timidity-cfg" "${timidity}/share/timidity/timidity.cfg")
-  ];
-
-  meta = {
-    homepage = "https://github.com/libsdl-org/SDL_mixer";
-    description = "SDL multi-channel audio mixer library";
-    license = lib.licenses.zlib;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 981ec74db2e1..79a3a3eb92c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24340,8 +24340,6 @@ with pkgs;
     };
   });
 
-  SDL2_mixer = callPackage ../development/libraries/SDL2_mixer { };
-
   SDL2_gfx = callPackage ../development/libraries/SDL2_gfx { };
 
   SDL2_sound = callPackage ../development/libraries/SDL2_sound {
