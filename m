From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/35] dispad: move to by-name
Date: Thu, 25 Jul 2024 20:40:00 +0000
Message-ID: <329997.patch.1ccc99fe9e1b@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/1ccc99fe9e1b5b916c2f98600098cb16169730ad
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dispad/package.nix | 24 ++++++++++++++++++++++++
 pkgs/tools/X11/dispad/default.nix  | 24 ------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 24 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/di/dispad/package.nix
 delete mode 100644 pkgs/tools/X11/dispad/default.nix

diff --git a/pkgs/by-name/di/dispad/package.nix b/pkgs/by-name/di/dispad/package.nix
new file mode 100644
index 000000000000..bf7007e1eda2
--- /dev/null
+++ b/pkgs/by-name/di/dispad/package.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv, fetchFromGitHub, libX11, libXi, libconfuse }:
+
+stdenv.mkDerivation rec {
+  pname = "dispad";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "BlueDragonX";
+    repo = "dispad";
+    rev = "v${version}";
+    sha256 = "0y0n9mf1hs3s706gkpmg1lh74m6vvkqc9rdbzgc6s2k7vdl2zp1y";
+  };
+
+  buildInputs = [ libX11 libXi libconfuse ];
+
+  meta = with lib; {
+    description = "Small daemon for disabling trackpads while typing";
+    homepage = "https://github.com/BlueDragonX/dispad";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ zimbatm ];
+    platforms = platforms.linux;
+    mainProgram = "dispad";
+  };
+}
diff --git a/pkgs/tools/X11/dispad/default.nix b/pkgs/tools/X11/dispad/default.nix
deleted file mode 100644
index bf7007e1eda2..000000000000
--- a/pkgs/tools/X11/dispad/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, libX11, libXi, libconfuse }:
-
-stdenv.mkDerivation rec {
-  pname = "dispad";
-  version = "0.3.1";
-
-  src = fetchFromGitHub {
-    owner = "BlueDragonX";
-    repo = "dispad";
-    rev = "v${version}";
-    sha256 = "0y0n9mf1hs3s706gkpmg1lh74m6vvkqc9rdbzgc6s2k7vdl2zp1y";
-  };
-
-  buildInputs = [ libX11 libXi libconfuse ];
-
-  meta = with lib; {
-    description = "Small daemon for disabling trackpads while typing";
-    homepage = "https://github.com/BlueDragonX/dispad";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ zimbatm ];
-    platforms = platforms.linux;
-    mainProgram = "dispad";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac1db94acc31..bc868ba3f413 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -915,8 +915,6 @@ with pkgs;
 
   dippi = callPackage ../tools/graphics/dippi { };
 
-  dispad = callPackage ../tools/X11/dispad { };
-
   diswall = callPackage ../applications/networking/diswall { };
 
   dupeguru = callPackage ../applications/misc/dupeguru {
