From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bakelite: unstable-2022-02-12 -> unstable-2023-03-30
Date: Wed, 09 Oct 2024 17:41:28 +0000
Message-ID: <347555.patch.36f6b0fd271e@nixpkgs.nixlore.dev>
In-Reply-To: <347555@nixpkgs.nixlore.dev>
References: <347555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347555/commits/36f6b0fd271e06dd0eba5ee1e04b093abb31fd4f
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bakelite/package.nix   | 39 ++++++++++++++++++++++++++
 pkgs/tools/backup/bakelite/default.nix | 35 -----------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 39 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/ba/bakelite/package.nix
 delete mode 100644 pkgs/tools/backup/bakelite/default.nix

diff --git a/pkgs/by-name/ba/bakelite/package.nix b/pkgs/by-name/ba/bakelite/package.nix
new file mode 100644
index 000000000000..7eb87f2b5a33
--- /dev/null
+++ b/pkgs/by-name/ba/bakelite/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bakelite";
+  version = "unstable-2023-03-30";
+
+  src = fetchFromGitHub {
+    owner = "richfelker";
+    repo = pname;
+    rev = "65d69e88e0972d1493ebbd9bf9d1bfde36272636";
+    hash = "sha256-OjBw9aYD2h7BWYgQzZp03hGCyQcRgmm2AjrcT/QrQAo=";
+  };
+
+  hardeningEnable = [ "pie" ];
+  preBuild = ''
+    # pipe2() is only exposed with _GNU_SOURCE
+    # Upstream makefile explicitly uses -O3 to improve SHA-3 performance
+    makeFlagsArray+=( CFLAGS="-D_GNU_SOURCE -g -O3" )
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bakelite $out/bin
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/richfelker/bakelite";
+    description = "Incremental backup with strong cryptographic confidentality";
+    mainProgram = "bakelite";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ mvs ];
+    # no support for Darwin (yet: https://github.com/richfelker/bakelite/pull/5)
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/backup/bakelite/default.nix b/pkgs/tools/backup/bakelite/default.nix
deleted file mode 100644
index d9505562768a..000000000000
--- a/pkgs/tools/backup/bakelite/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, fetchFromGitHub }:
-
-stdenv.mkDerivation rec {
-  pname = "bakelite";
-  version = "unstable-2022-02-12";
-
-  src = fetchFromGitHub {
-    owner = "richfelker";
-    repo = pname;
-    rev = "373901734d114e42aa385e6a7843745674e4ca08";
-    hash = "sha256-HBnYlUyTkvPTbdsZD02yCq5C7yXOHYK4l4mDRUkcN5I=";
-  };
-
-  hardeningEnable = [ "pie" ];
-  preBuild = ''
-    # pipe2() is only exposed with _GNU_SOURCE
-    # Upstream makefile explicitly uses -O3 to improve SHA-3 performance
-    makeFlagsArray+=( CFLAGS="-D_GNU_SOURCE -g -O3" )
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp bakelite $out/bin
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/richfelker/bakelite";
-    description = "Incremental backup with strong cryptographic confidentality";
-    mainProgram = "bakelite";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ mvs ];
-    # no support for Darwin (yet: https://github.com/richfelker/bakelite/pull/5)
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11c6eeb65b4f..da1b879af9c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -313,8 +313,6 @@ with pkgs;
 
   beeper = callPackage ../applications/networking/instant-messengers/beeper { };
 
-  bakelite = callPackage ../tools/backup/bakelite { };
-
   bearer = callPackage ../development/tools/bearer { };
 
   benthos = callPackage ../development/tools/benthos { };
