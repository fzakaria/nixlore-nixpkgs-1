From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fm-tune: migrate to by-name
Date: Tue, 17 Oct 2023 04:11:20 +0000
Message-ID: <261556.patch.ea8ed233faa9@nixpkgs.nixlore.dev>
In-Reply-To: <261556@nixpkgs.nixlore.dev>
References: <261556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261556/commits/ea8ed233faa9751b7ac54f7547e47de9e9c60e1a
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/fm-tune/default.nix | 32 ---------------------
 pkgs/by-name/fm/fm-tune/package.nix         | 32 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/radio/fm-tune/default.nix
 create mode 100644 pkgs/by-name/fm/fm-tune/package.nix

diff --git a/pkgs/applications/radio/fm-tune/default.nix b/pkgs/applications/radio/fm-tune/default.nix
deleted file mode 100644
index 59c61dc4ed5b..000000000000
--- a/pkgs/applications/radio/fm-tune/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, liquid-dsp, soapysdr }:
-
-stdenv.mkDerivation rec {
-  pname = "fm-tune";
-  version = "1.1";
-
-  src = fetchFromGitHub {
-    owner = "viraptor";
-    repo = "fm_tune";
-    rev = version;
-    sha256 = "pwL2G1Ni1Ixw/N0diSoGGIoVrtmF92mWZ5i57OOvkX4=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ liquid-dsp soapysdr ];
-
-  meta = with lib; {
-    description = "Find initial calibration offset for SDR devices";
-    longDescription = ''
-      fm_tune finds the initial offset for calibrating an SDR device. This is
-      based a given FM radio station frequency. The offset given by this tool is
-      not precise, but can be useful as a starting point for other tools which
-      cannot correct for very large errors.
-    '';
-    homepage = "https://github.com/viraptor/fm_tune";
-    license = licenses.asl20;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ viraptor ];
-    mainProgram = "fm_tune";
-  };
-}
diff --git a/pkgs/by-name/fm/fm-tune/package.nix b/pkgs/by-name/fm/fm-tune/package.nix
new file mode 100644
index 000000000000..59c61dc4ed5b
--- /dev/null
+++ b/pkgs/by-name/fm/fm-tune/package.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, liquid-dsp, soapysdr }:
+
+stdenv.mkDerivation rec {
+  pname = "fm-tune";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "viraptor";
+    repo = "fm_tune";
+    rev = version;
+    sha256 = "pwL2G1Ni1Ixw/N0diSoGGIoVrtmF92mWZ5i57OOvkX4=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ liquid-dsp soapysdr ];
+
+  meta = with lib; {
+    description = "Find initial calibration offset for SDR devices";
+    longDescription = ''
+      fm_tune finds the initial offset for calibrating an SDR device. This is
+      based a given FM radio station frequency. The offset given by this tool is
+      not precise, but can be useful as a starting point for other tools which
+      cannot correct for very large errors.
+    '';
+    homepage = "https://github.com/viraptor/fm_tune";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ viraptor ];
+    mainProgram = "fm_tune";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6441e432e539..c1ac7813dc01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1846,8 +1846,6 @@ with pkgs;
 
   fm = callPackage ../applications/file-managers/fm { };
 
-  fm-tune = callPackage ../applications/radio/fm-tune { };
-
   fwbuilder = libsForQt5.callPackage ../tools/security/fwbuilder { };
 
   hblock = callPackage ../tools/networking/hblock { };
