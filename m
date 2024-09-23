From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] libremidi: migrate to by-name
Date: Mon, 23 Sep 2024 13:42:59 +0000
Message-ID: <343963.patch.aff7901ec8fd@nixpkgs.nixlore.dev>
In-Reply-To: <343963@nixpkgs.nixlore.dev>
References: <343963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343963/commits/aff7901ec8fd6dac36d5fcc7d6515a6d57f4ded2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libremidi/package.nix         | 48 +++++++++++++++++++
 .../libraries/libremidi/default.nix           | 48 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/li/libremidi/package.nix
 delete mode 100644 pkgs/development/libraries/libremidi/default.nix

diff --git a/pkgs/by-name/li/libremidi/package.nix b/pkgs/by-name/li/libremidi/package.nix
new file mode 100644
index 000000000000..c47ddf4beb9b
--- /dev/null
+++ b/pkgs/by-name/li/libremidi/package.nix
@@ -0,0 +1,48 @@
+{ alsa-lib
+, cmake
+, darwin
+, fetchFromGitHub
+, lib
+, stdenv
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks)
+    CoreAudio
+    CoreFoundation
+    CoreMIDI
+    CoreServices;
+in
+stdenv.mkDerivation rec {
+  pname = "libremidi";
+  version = "4.4.0";
+
+  src = fetchFromGitHub {
+    owner = "jcelerier";
+    repo = "libremidi";
+    rev = "v${version}";
+    hash = "sha256-raVBJ75/UmM3P69s8VNUXRE/2jV4WqPIfI4eXaf6UEg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = lib.optional stdenv.hostPlatform.isLinux alsa-lib
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    CoreAudio
+    CoreFoundation
+    CoreMIDI
+    CoreServices
+  ];
+
+  postInstall = ''
+    cp -r $src/include $out
+  '';
+
+  meta = {
+    description = "Modern C++ MIDI real-time & file I/O library";
+    homepage = "https://github.com/jcelerier/libremidi";
+    maintainers = [ ];
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/libremidi/default.nix b/pkgs/development/libraries/libremidi/default.nix
deleted file mode 100644
index c47ddf4beb9b..000000000000
--- a/pkgs/development/libraries/libremidi/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ alsa-lib
-, cmake
-, darwin
-, fetchFromGitHub
-, lib
-, stdenv
-}:
-
-let
-  inherit (darwin.apple_sdk.frameworks)
-    CoreAudio
-    CoreFoundation
-    CoreMIDI
-    CoreServices;
-in
-stdenv.mkDerivation rec {
-  pname = "libremidi";
-  version = "4.4.0";
-
-  src = fetchFromGitHub {
-    owner = "jcelerier";
-    repo = "libremidi";
-    rev = "v${version}";
-    hash = "sha256-raVBJ75/UmM3P69s8VNUXRE/2jV4WqPIfI4eXaf6UEg=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = lib.optional stdenv.hostPlatform.isLinux alsa-lib
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    CoreAudio
-    CoreFoundation
-    CoreMIDI
-    CoreServices
-  ];
-
-  postInstall = ''
-    cp -r $src/include $out
-  '';
-
-  meta = {
-    description = "Modern C++ MIDI real-time & file I/O library";
-    homepage = "https://github.com/jcelerier/libremidi";
-    maintainers = [ ];
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81c25aa04630..39d24d0931a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21276,8 +21276,6 @@ with pkgs;
 
   librem = callPackage ../development/libraries/librem { };
 
-  libremidi = callPackage ../development/libraries/libremidi { };
-
   libremines = qt6.callPackage ../games/libremines { };
 
   librelp = callPackage ../development/libraries/librelp { };
