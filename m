From: "Tomas Antonio Lopez" <entropy.overseer@entropic.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] srht-gen-oauth-tok: init at 0.1
Date: Fri, 01 Dec 2023 00:16:27 +0000
Message-ID: <271324.patch.1c2a4b971eb0@nixpkgs.nixlore.dev>
In-Reply-To: <271324@nixpkgs.nixlore.dev>
References: <271324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271324/commits/1c2a4b971eb0e683a85d1adcc97acd6f9b51e65b
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Promote the srht-gen-oauth-tok package to a Nixpkgs package.
---
 nixos/tests/sourcehut/nodes/common.nix        |  2 +-
 nixos/tests/sourcehut/srht-gen-oauth-tok.nix  | 31 --------------
 .../by-name/sr/srht-gen-oauth-tok/package.nix | 42 +++++++++++++++++++
 3 files changed, 43 insertions(+), 32 deletions(-)
 delete mode 100644 nixos/tests/sourcehut/srht-gen-oauth-tok.nix
 create mode 100644 pkgs/by-name/sr/srht-gen-oauth-tok/package.nix

diff --git a/nixos/tests/sourcehut/nodes/common.nix b/nixos/tests/sourcehut/nodes/common.nix
index 79626eb582ef..f0a81358f972 100644
--- a/nixos/tests/sourcehut/nodes/common.nix
+++ b/nixos/tests/sourcehut/nodes/common.nix
@@ -102,6 +102,6 @@ in
 
   environment.systemPackages = with pkgs; [
     hut # For interacting with the Sourcehut APIs via CLI
-    (callPackage ../srht-gen-oauth-tok.nix { }) # To automatically generate OAuth tokens
+    srht-gen-oauth-tok # To automatically generate user OAuth tokens
   ];
 }
diff --git a/nixos/tests/sourcehut/srht-gen-oauth-tok.nix b/nixos/tests/sourcehut/srht-gen-oauth-tok.nix
deleted file mode 100644
index 0a6527c9ecbb..000000000000
--- a/nixos/tests/sourcehut/srht-gen-oauth-tok.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, pkgs, lib, fetchFromSourcehut }:
-
-let
-  perl = pkgs.perl.withPackages (pps: [
-    pps.CryptSSLeay
-    pps.WWWMechanize
-    pps.XMLLibXML
-  ]);
-in
-stdenv.mkDerivation rec {
-  pname = "srht-gen-oauth-tok";
-  version = "0.1";
-
-  src = fetchFromSourcehut {
-    domain = "entropic.network";
-    owner = "~nessdoor";
-    repo = pname;
-    rev = version;
-    hash = "sha256-GcqP3XbVw2sR5n4+aLUmA4fthNkuVAGnhV1h7suJYdI=";
-  };
-
-  buildInputs = [ perl ];
-  nativeBuildInputs = [ perl ];
-
-  installPhase = "install -Dm755 srht-gen-oauth-tok $out/bin/srht-gen-oauth-tok";
-
-  meta = {
-    description = "A script to register a new Sourcehut OAuth token for the given user";
-    license = lib.licenses.gpl3;
-  };
-}
diff --git a/pkgs/by-name/sr/srht-gen-oauth-tok/package.nix b/pkgs/by-name/sr/srht-gen-oauth-tok/package.nix
new file mode 100644
index 000000000000..16a0b2c2cfd7
--- /dev/null
+++ b/pkgs/by-name/sr/srht-gen-oauth-tok/package.nix
@@ -0,0 +1,42 @@
+{ stdenv, pkgs, lib, fetchFromSourcehut, nixosTests }:
+
+let
+  perl = pkgs.perl.withPackages (pps: [
+    pps.CryptSSLeay
+    pps.WWWMechanize
+    pps.XMLLibXML
+  ]);
+in
+stdenv.mkDerivation rec {
+  pname = "srht-gen-oauth-tok";
+  version = "0.1";
+
+  src = fetchFromSourcehut {
+    domain = "entropic.network";
+    owner = "~nessdoor";
+    repo = pname;
+    rev = version;
+    hash = "sha256-GcqP3XbVw2sR5n4+aLUmA4fthNkuVAGnhV1h7suJYdI=";
+  };
+
+  buildInputs = [ perl ];
+  nativeBuildInputs = [ perl ];
+
+  installPhase = "install -Dm755 srht-gen-oauth-tok $out/bin/srht-gen-oauth-tok";
+
+  passthru.tests.sourcehut = nixosTests.sourcehut;
+
+  meta = {
+    description = "A script to register a new Sourcehut OAuth token for a given user";
+    longDescription = ''
+      srht-gen-oauth-tok is a Perl script for automating the generation of user
+      OAuth tokens for Sourcehut-based code forges. This is done by emulating a
+      browser and interacting with the Web interface.
+    '';
+    maintainers = with lib.maintainers; [ nessdoor ];
+    mainProgram = "srht-gen-oauth-tok";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.all;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+}
