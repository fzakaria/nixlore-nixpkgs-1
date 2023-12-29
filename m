From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ataripp: migrate to by-name
Date: Fri, 29 Dec 2023 18:20:34 +0000
Message-ID: <277586.patch.6f4daaafe58c@nixpkgs.nixlore.dev>
In-Reply-To: <277586@nixpkgs.nixlore.dev>
References: <277586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277586/commits/6f4daaafe58ce280cba781498279b5a22bf38623
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/atari++/default.nix             | 49 -------------------
 pkgs/by-name/at/ataripp/package.nix           | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/emulators/atari++/default.nix
 create mode 100644 pkgs/by-name/at/ataripp/package.nix

diff --git a/pkgs/applications/emulators/atari++/default.nix b/pkgs/applications/emulators/atari++/default.nix
deleted file mode 100644
index f78bf7e4cf06..000000000000
--- a/pkgs/applications/emulators/atari++/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, SDL
-, alsa-lib
-, gcc-unwrapped
-, libICE
-, libSM
-, libX11
-, libXext
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "atari++";
-  version = "1.85";
-
-  src = fetchurl {
-    url = "http://www.xl-project.com/download/atari++_${finalAttrs.version}.tar.gz";
-    hash = "sha256-LbGTVUs1XXR+QfDhCxX9UMkQ3bnk4z0ckl94Cwwe9IQ=";
-  };
-
-  buildInputs = [
-    SDL
-    alsa-lib
-    gcc-unwrapped
-    libICE
-    libSM
-    libX11
-    libXext
-  ];
-
-  postFixup = ''
-    patchelf --set-rpath ${lib.makeLibraryPath finalAttrs.buildInputs} "$out/bin/atari++"
-  '';
-
-  meta = with lib; {
-    homepage = "http://www.xl-project.com/";
-    description = "An enhanced, cycle-accurated Atari emulator";
-    longDescription = ''
-      The Atari++ Emulator is a Unix based emulator of the Atari eight bit
-      computers, namely the Atari 400 and 800, the Atari 400XL, 800XL and 130XE,
-      and the Atari 5200 game console. The emulator is auto-configurable and
-      will compile on a variety of systems (Linux, Solaris, Irix).
-    '';
-    maintainers = [ maintainers.AndersonTorres ];
-    license = licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/at/ataripp/package.nix b/pkgs/by-name/at/ataripp/package.nix
new file mode 100644
index 000000000000..f78bf7e4cf06
--- /dev/null
+++ b/pkgs/by-name/at/ataripp/package.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchurl
+, SDL
+, alsa-lib
+, gcc-unwrapped
+, libICE
+, libSM
+, libX11
+, libXext
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "atari++";
+  version = "1.85";
+
+  src = fetchurl {
+    url = "http://www.xl-project.com/download/atari++_${finalAttrs.version}.tar.gz";
+    hash = "sha256-LbGTVUs1XXR+QfDhCxX9UMkQ3bnk4z0ckl94Cwwe9IQ=";
+  };
+
+  buildInputs = [
+    SDL
+    alsa-lib
+    gcc-unwrapped
+    libICE
+    libSM
+    libX11
+    libXext
+  ];
+
+  postFixup = ''
+    patchelf --set-rpath ${lib.makeLibraryPath finalAttrs.buildInputs} "$out/bin/atari++"
+  '';
+
+  meta = with lib; {
+    homepage = "http://www.xl-project.com/";
+    description = "An enhanced, cycle-accurated Atari emulator";
+    longDescription = ''
+      The Atari++ Emulator is a Unix based emulator of the Atari eight bit
+      computers, namely the Atari 400 and 800, the Atari 400XL, 800XL and 130XE,
+      and the Atari 5200 game console. The emulator is auto-configurable and
+      will compile on a variety of systems (Linux, Solaris, Irix).
+    '';
+    maintainers = [ maintainers.AndersonTorres ];
+    license = licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 863e7e076bda..a49a30d3e0c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2641,8 +2641,6 @@ with pkgs;
 
   atari800 = callPackage ../applications/emulators/atari800 { };
 
-  ataripp = callPackage ../applications/emulators/atari++ { };
-
   attract-mode = callPackage ../applications/emulators/attract-mode { };
 
   basiliskii = callPackage ../applications/emulators/basiliskii { };
