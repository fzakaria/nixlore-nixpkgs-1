From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/49] SDL2_sound: migrate to by-name
Date: Wed, 01 May 2024 22:02:26 +0000
Message-ID: <308379.patch.af3995746a75@nixpkgs.nixlore.dev>
In-Reply-To: <308379@nixpkgs.nixlore.dev>
References: <308379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308379/commits/af3995746a75b9f0a15cd359a0cac4d78726106c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_sound/package.nix        | 49 +++++++++++++++++++
 .../libraries/SDL2_sound/default.nix          | 49 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 50 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/sd/SDL2_sound/package.nix
 delete mode 100644 pkgs/development/libraries/SDL2_sound/default.nix

diff --git a/pkgs/by-name/sd/SDL2_sound/package.nix b/pkgs/by-name/sd/SDL2_sound/package.nix
new file mode 100644
index 000000000000..056991c9aca4
--- /dev/null
+++ b/pkgs/by-name/sd/SDL2_sound/package.nix
@@ -0,0 +1,49 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, fetchpatch
+, cmake
+, SDL2
+, flac
+, libmikmod
+, libvorbis
+, timidity
+, AudioToolbox
+, CoreAudio
+}:
+
+stdenv.mkDerivation rec {
+  pname = "SDL2_sound";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "icculus";
+    repo = "SDL_sound";
+    rev = "v${version}";
+    sha256 = "sha256-N2znqy58tMHgYa07vEsSedWLRhoJzDoINcsUu0UYLnA=";
+  };
+
+  patches = [
+    (fetchpatch {
+      # https://github.com/icculus/SDL_sound/pull/32 - fix build on darwin
+      # can be dropped on the next update
+      url = "https://github.com/icculus/SDL_sound/commit/c15d75b7720113b28639baad284f45f943846294.patch";
+      sha256 = "sha256-4GL8unsZ7eNkzjLXq9QdaxFQMzX2tdP0cBR1jTaRLc0=";
+    })
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [ "-DSDLSOUND_DECODER_MIDI=1" ];
+
+  buildInputs = [ SDL2 flac libmikmod libvorbis timidity ]
+    ++ lib.optionals stdenv.isDarwin [ AudioToolbox CoreAudio ];
+
+  meta = with lib; {
+    description = "SDL2 sound library";
+    mainProgram = "playsound";
+    platforms = platforms.unix;
+    license = licenses.zlib;
+    homepage = "https://www.icculus.org/SDL_sound/";
+  };
+}
diff --git a/pkgs/development/libraries/SDL2_sound/default.nix b/pkgs/development/libraries/SDL2_sound/default.nix
deleted file mode 100644
index 056991c9aca4..000000000000
--- a/pkgs/development/libraries/SDL2_sound/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, fetchpatch
-, cmake
-, SDL2
-, flac
-, libmikmod
-, libvorbis
-, timidity
-, AudioToolbox
-, CoreAudio
-}:
-
-stdenv.mkDerivation rec {
-  pname = "SDL2_sound";
-  version = "2.0.1";
-
-  src = fetchFromGitHub {
-    owner = "icculus";
-    repo = "SDL_sound";
-    rev = "v${version}";
-    sha256 = "sha256-N2znqy58tMHgYa07vEsSedWLRhoJzDoINcsUu0UYLnA=";
-  };
-
-  patches = [
-    (fetchpatch {
-      # https://github.com/icculus/SDL_sound/pull/32 - fix build on darwin
-      # can be dropped on the next update
-      url = "https://github.com/icculus/SDL_sound/commit/c15d75b7720113b28639baad284f45f943846294.patch";
-      sha256 = "sha256-4GL8unsZ7eNkzjLXq9QdaxFQMzX2tdP0cBR1jTaRLc0=";
-    })
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  cmakeFlags = [ "-DSDLSOUND_DECODER_MIDI=1" ];
-
-  buildInputs = [ SDL2 flac libmikmod libvorbis timidity ]
-    ++ lib.optionals stdenv.isDarwin [ AudioToolbox CoreAudio ];
-
-  meta = with lib; {
-    description = "SDL2 sound library";
-    mainProgram = "playsound";
-    platforms = platforms.unix;
-    license = licenses.zlib;
-    homepage = "https://www.icculus.org/SDL_sound/";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea61052ce790..a4f49bbb7fff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24207,7 +24207,7 @@ with pkgs;
     };
   });
 
-  SDL2_sound = callPackage ../development/libraries/SDL2_sound {
+  SDL2_sound = callPackage ../by-name/sd/SDL2_sound/package.nix {
     inherit (darwin.apple_sdk.frameworks) AudioToolbox CoreAudio;
   };
 
