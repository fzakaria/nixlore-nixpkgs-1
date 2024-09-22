From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] plantuml-server: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Sun, 22 Sep 2024 14:47:08 +0000
Message-ID: <343735.patch.8078f7fda86e@nixpkgs.nixlore.dev>
In-Reply-To: <343735@nixpkgs.nixlore.dev>
References: <343735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343735/commits/8078f7fda86e3e1069e133c5f46ee936b0e06c5b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plantuml-server/package.nix | 36 +++++++++++++++++++++
 pkgs/tools/misc/plantuml-server/default.nix | 32 ------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 36 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/pl/plantuml-server/package.nix
 delete mode 100644 pkgs/tools/misc/plantuml-server/default.nix

diff --git a/pkgs/by-name/pl/plantuml-server/package.nix b/pkgs/by-name/pl/plantuml-server/package.nix
new file mode 100644
index 000000000000..a8125475df88
--- /dev/null
+++ b/pkgs/by-name/pl/plantuml-server/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "plantuml-server";
+  version = "1.2024.7";
+
+  src = fetchurl {
+    url = "https://github.com/plantuml/plantuml-server/releases/download/v${version}/plantuml-v${version}.war";
+    hash = "sha256-9YTclV+FoiNbcpeNtlbbozqjB1BN9EJn03CzyHDbC+8=";
+  };
+
+  dontUnpack = true;
+
+  postInstall = ''
+    mkdir -p "$out/webapps"
+    cp "$src" "$out/webapps/plantuml.war"
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) plantuml-server;
+  };
+
+  meta = with lib; {
+    description = "Web application to generate UML diagrams on-the-fly";
+    homepage = "https://plantuml.com/";
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    license = licenses.gpl3Plus;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ truh ];
+  };
+}
diff --git a/pkgs/tools/misc/plantuml-server/default.nix b/pkgs/tools/misc/plantuml-server/default.nix
deleted file mode 100644
index 0eed91bdb99e..000000000000
--- a/pkgs/tools/misc/plantuml-server/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, fetchurl, nixosTests }:
-
-let
-  version = "1.2024.7";
-in
-stdenv.mkDerivation rec {
-  pname = "plantuml-server";
-  inherit version;
-  src = fetchurl {
-    url = "https://github.com/plantuml/plantuml-server/releases/download/v${version}/plantuml-v${version}.war";
-    sha256 = "sha256-9YTclV+FoiNbcpeNtlbbozqjB1BN9EJn03CzyHDbC+8=";
-  };
-
-  dontUnpack = true;
-  installPhase = ''
-    mkdir -p "$out/webapps"
-    cp "$src" "$out/webapps/plantuml.war"
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) plantuml-server;
-  };
-
-  meta = with lib; {
-    description = "Web application to generate UML diagrams on-the-fly";
-    homepage = "https://plantuml.com/";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.gpl3Plus;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ truh ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fcc190c508a..4bcf9fed1ca2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11319,8 +11319,6 @@ with pkgs;
 
   pk2cmd = callPackage ../tools/misc/pk2cmd { };
 
-  plantuml-server = callPackage ../tools/misc/plantuml-server { };
-
   plan9port = darwin.apple_sdk_11_0.callPackage ../tools/system/plan9port {
     inherit (darwin.apple_sdk_11_0.frameworks) Carbon Cocoa IOKit Metal QuartzCore;
     inherit (darwin) DarwinTools;
