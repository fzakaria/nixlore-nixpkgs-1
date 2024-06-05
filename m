From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qrcode: move to by-name, add update script, add lucasew as maintainer
Date: Wed, 05 Jun 2024 17:36:05 +0000
Message-ID: <317514.patch.5ecd26411a2a@nixpkgs.nixlore.dev>
In-Reply-To: <317514@nixpkgs.nixlore.dev>
References: <317514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317514/commits/5ecd26411a2a4f63995f52524c31599afdf439ab
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/qr/qrcode/package.nix     | 32 ++++++++++++++++++++++++++
 pkgs/tools/graphics/qrcode/default.nix | 30 ------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 32 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/qr/qrcode/package.nix
 delete mode 100644 pkgs/tools/graphics/qrcode/default.nix

diff --git a/pkgs/by-name/qr/qrcode/package.nix b/pkgs/by-name/qr/qrcode/package.nix
new file mode 100644
index 000000000000..2b753397244c
--- /dev/null
+++ b/pkgs/by-name/qr/qrcode/package.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchFromGitHub, unstableGitUpdater }:
+
+stdenv.mkDerivation {
+  pname = "qrcode";
+  version = "unstable-2023-12-02";
+
+  src = fetchFromGitHub {
+    owner = "qsantos";
+    repo = "qrcode";
+    rev = "96fac69ad3e4f616ce75c0e3ef4ed0574cfab315";
+    hash = "sha256-Aesjys6FchB6qcLRWJNGfcEZRlO3stw3+IM8Xe2pF+Q=";
+  };
+
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
+  installPhase = ''
+    mkdir -p "$out"/{bin,share/doc/qrcode}
+    cp qrcode "$out/bin"
+    cp DOCUMENTATION LICENCE "$out/share/doc/qrcode"
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = with lib; {
+    description = "A small QR-code tool";
+    homepage = "https://github.com/qsantos/qrcode";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ raskin lucasew ];
+    platforms = with platforms; unix;
+    mainProgram = "qrcode";
+  };
+}
diff --git a/pkgs/tools/graphics/qrcode/default.nix b/pkgs/tools/graphics/qrcode/default.nix
deleted file mode 100644
index e870f53da82e..000000000000
--- a/pkgs/tools/graphics/qrcode/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, stdenv, fetchFromGitHub }:
-
-stdenv.mkDerivation {
-  pname = "qrcode";
-  version = "unstable-2023-12-02";
-
-  src = fetchFromGitHub {
-    owner = "qsantos";
-    repo = "qrcode";
-    rev = "96fac69ad3e4f616ce75c0e3ef4ed0574cfab315";
-    hash = "sha256-Aesjys6FchB6qcLRWJNGfcEZRlO3stw3+IM8Xe2pF+Q=";
-  };
-
-  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
-
-  installPhase = ''
-    mkdir -p "$out"/{bin,share/doc/qrcode}
-    cp qrcode "$out/bin"
-    cp DOCUMENTATION LICENCE "$out/share/doc/qrcode"
-  '';
-
-  meta = with lib; {
-    description = "A small QR-code tool";
-    homepage = "https://github.com/qsantos/qrcode";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ raskin ];
-    platforms = with platforms; unix;
-    mainProgram = "qrcode";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16108f9ccc81..963bc98a2450 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33888,8 +33888,6 @@ with pkgs;
 
   qpwgraph = qt6Packages.callPackage ../applications/audio/qpwgraph { };
 
-  qrcode = callPackage ../tools/graphics/qrcode { };
-
   qsampler = libsForQt5.callPackage ../applications/audio/qsampler { };
 
   qscreenshot = libsForQt5.callPackage ../applications/graphics/qscreenshot { };
