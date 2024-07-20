From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] theforceengine: move to by-name
Date: Sat, 20 Jul 2024 19:21:58 +0000
Message-ID: <328725.patch.1f374f0c8dbe@nixpkgs.nixlore.dev>
In-Reply-To: <328725@nixpkgs.nixlore.dev>
References: <328725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328725/commits/1f374f0c8dbea13e29dd91c80cf45c28b47f5661
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theforceengine/package.nix | 64 ++++++++++++++++++++++
 pkgs/games/theforceengine/default.nix      | 64 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 64 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/th/theforceengine/package.nix
 delete mode 100644 pkgs/games/theforceengine/default.nix

diff --git a/pkgs/by-name/th/theforceengine/package.nix b/pkgs/by-name/th/theforceengine/package.nix
new file mode 100644
index 000000000000..4b66b253f9e0
--- /dev/null
+++ b/pkgs/by-name/th/theforceengine/package.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, SDL2
+, SDL2_image
+, rtaudio
+, rtmidi
+, glew
+, alsa-lib
+, cmake
+, pkg-config
+, zenity
+}:
+let
+  # package depends on SDL2main static library
+  SDL2' = SDL2.override {
+    withStatic = true;
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "theforceengine";
+  version = "1.10.000";
+
+  src = fetchFromGitHub {
+    owner = "luciusDXL";
+    repo = "TheForceEngine";
+    rev = "v${version}";
+    hash = "sha256-oEcjHb6HY5qxKuPoNBuobPbdi39hUUWtKSb7FbAfEpc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2'
+    SDL2_image
+    rtaudio
+    rtmidi
+    glew
+    alsa-lib
+  ];
+
+  prePatch = ''
+    # use nix store path instead of hardcoded /usr/share for support data
+    substituteInPlace TheForceEngine/TFE_FileSystem/paths-posix.cpp \
+      --replace-fail "/usr/share" "$out/share"
+
+    # use zenity from nix store
+    substituteInPlace TheForceEngine/TFE_Ui/portable-file-dialogs.h \
+      --replace-fail "check_program(\"zenity\")" "check_program(\"${lib.getExe zenity}\")" \
+      --replace-fail "flags(flag::has_zenity) ? \"zenity\"" "flags(flag::has_zenity) ? \"${lib.getExe zenity}\""
+  '';
+
+  meta = with lib; {
+    description = "Modern \"Jedi Engine\" replacement supporting Dark Forces, mods, and in the future, Outlaws";
+    mainProgram = "theforceengine";
+    homepage = "https://theforceengine.github.io";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ devusb ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/games/theforceengine/default.nix b/pkgs/games/theforceengine/default.nix
deleted file mode 100644
index 4b66b253f9e0..000000000000
--- a/pkgs/games/theforceengine/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, SDL2
-, SDL2_image
-, rtaudio
-, rtmidi
-, glew
-, alsa-lib
-, cmake
-, pkg-config
-, zenity
-}:
-let
-  # package depends on SDL2main static library
-  SDL2' = SDL2.override {
-    withStatic = true;
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "theforceengine";
-  version = "1.10.000";
-
-  src = fetchFromGitHub {
-    owner = "luciusDXL";
-    repo = "TheForceEngine";
-    rev = "v${version}";
-    hash = "sha256-oEcjHb6HY5qxKuPoNBuobPbdi39hUUWtKSb7FbAfEpc=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    SDL2'
-    SDL2_image
-    rtaudio
-    rtmidi
-    glew
-    alsa-lib
-  ];
-
-  prePatch = ''
-    # use nix store path instead of hardcoded /usr/share for support data
-    substituteInPlace TheForceEngine/TFE_FileSystem/paths-posix.cpp \
-      --replace-fail "/usr/share" "$out/share"
-
-    # use zenity from nix store
-    substituteInPlace TheForceEngine/TFE_Ui/portable-file-dialogs.h \
-      --replace-fail "check_program(\"zenity\")" "check_program(\"${lib.getExe zenity}\")" \
-      --replace-fail "flags(flag::has_zenity) ? \"zenity\"" "flags(flag::has_zenity) ? \"${lib.getExe zenity}\""
-  '';
-
-  meta = with lib; {
-    description = "Modern \"Jedi Engine\" replacement supporting Dark Forces, mods, and in the future, Outlaws";
-    mainProgram = "theforceengine";
-    homepage = "https://theforceengine.github.io";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ devusb ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2018bdc1ec2..dcc6126f45c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36826,8 +36826,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
 
-  theforceengine = callPackage ../games/theforceengine { };
-
   tbe = libsForQt5.callPackage ../games/the-butterfly-effect { };
 
   tbls = callPackage ../tools/misc/tbls { };
