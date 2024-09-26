From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 87/89] srcOnly: some readability improvements
Date: Thu, 26 Sep 2024 17:48:04 +0000
Message-ID: <344699.patch.fbebd38cd737@nixpkgs.nixlore.dev>
In-Reply-To: <344699@nixpkgs.nixlore.dev>
References: <344699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344699/commits/fbebd38cd7373e7741194964ee320b1cd19b1144
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/src-only/default.nix | 36 ++++++++++++++++---------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
index cd8572629cad..13a768f7f36b 100644
--- a/pkgs/build-support/src-only/default.nix
+++ b/pkgs/build-support/src-only/default.nix
@@ -1,4 +1,5 @@
-{ stdenv }:
+{ lib, stdenv }:
+
 # srcOnly is a utility builder that only fetches and unpacks the given `src`,
 # and optionally patching with `patches` or adding build inputs.
 #
@@ -6,17 +7,28 @@
 #
 # > srcOnly pkgs.hello
 #
+
 attrs:
 let
-  args = if builtins.hasAttr "drvAttrs" attrs then attrs.drvAttrs else attrs;
-  name = if builtins.hasAttr "name" args then args.name else "${args.pname}-${args.version}";
+  args = attrs.drvAttrs or attrs;
+  name = args.name or "${args.pname}-${args.version}";
+  drv = stdenv.mkDerivation (
+    args
+    // {
+      name = "${name}-source";
+
+      phases = [
+        "unpackPhase"
+        "patchPhase"
+        "installPhase"
+      ];
+      separateDebugInfo = false;
+
+      dontUnpack = false;
+
+      dontInstall = false;
+      installPhase = "cp -pr --reflink=auto -- . $out";
+    }
+  );
 in
-stdenv.mkDerivation (args // {
-  name = "${name}-source";
-  installPhase = "cp -pr --reflink=auto -- . $out";
-  outputs = [ "out" ];
-  separateDebugInfo = false;
-  dontUnpack = false;
-  dontInstall = false;
-  phases = ["unpackPhase" "patchPhase" "installPhase"];
-})
+drv
