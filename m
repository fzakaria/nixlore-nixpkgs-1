From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice: add withExtensions support
Date: Sun, 08 Sep 2024 08:35:39 +0000
Message-ID: <340468.patch.88db6b63eb1d@nixpkgs.nixlore.dev>
In-Reply-To: <340468@nixpkgs.nixlore.dev>
References: <340468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340468/commits/88db6b63eb1dcdcd850ef5c5e58123a1b6319ec6
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/libreoffice/default.nix            | 50 +++++++++++++++++++
 .../office/libreoffice/extensions.nix         | 25 ++++++++++
 .../office/libreoffice/wrapper.nix            |  2 +
 3 files changed, 77 insertions(+)
 create mode 100644 pkgs/applications/office/libreoffice/extensions.nix

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index f0ffec6d9275..1d56d57e0b4a 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -1,4 +1,5 @@
 { stdenv
+, stdenvNoCC
 , fetchurl
 , fetchgit
 , fetchpatch2
@@ -149,6 +150,9 @@
 , qttools ? null
 , solid ? null
 , sonnet ? null
+
+# List of extensions/plugins to include.
+, withExtensions ? [ ]
 }:
 
 assert builtins.elem variant [ "fresh" "still" "collabora" ];
@@ -229,6 +233,50 @@ let
   };
   tarballPath = "external/tarballs";
 
+  # Builder for LibreOffice extensions.
+  mkLibreOfficeExtension =
+    {
+      pname,
+      version,
+      url,
+      hash,
+      ...
+    }@args:
+    stdenvNoCC.mkDerivation (
+      {
+        src = fetchurl { inherit url hash; };
+        meta = {
+          inherit (libreoffice.meta) platforms maintainers;
+        } // args.meta or { };
+      }
+      // (removeAttrs args [
+        "url"
+        "hash"
+        "meta"
+      ])
+    );
+
+  extensions = callPackages ./extensions.nix { inherit mkAzExtension; };
+
+  extensionDir = stdenvNoCC.mkDerivation {
+    name = "libreoffice-extensions";
+    dontUnpack = true;
+    installPhase =
+      let
+        namePaths = map (p: "${p.pname},${p}/") withExtensions;
+      in
+      ''
+        for line in ${lib.concatStringsSep " " namePaths}; do
+          name=$(echo $line | cut -d',' -f1)
+          path=$(echo $line | cut -d',' -f2)
+          mkdir -p $out/$name
+          for f in $(ls $path); do
+            ln -s $path/$f $out/$name/$f
+          done
+        done
+      '';
+  };
+
 in stdenv.mkDerivation (finalAttrs: {
   pname = "libreoffice";
   inherit version;
@@ -587,6 +635,8 @@ in stdenv.mkDerivation (finalAttrs: {
   dontWrapQtApps = true;
 
   passthru = {
+    inherit extensions extensionDir;
+    withExtensions = extensions: libreoffice-unwrapped.override { withExtensions = extensions; };
     inherit srcs;
     jdk = jre';
     python = python311; # for unoconv
diff --git a/pkgs/applications/office/libreoffice/extensions.nix b/pkgs/applications/office/libreoffice/extensions.nix
new file mode 100644
index 000000000000..9c4a00b62427
--- /dev/null
+++ b/pkgs/applications/office/libreoffice/extensions.nix
@@ -0,0 +1,25 @@
+# Manually packaged extensions for azure-cli
+#
+# Checkout ./README.md for more information.
+
+{
+  lib,
+  mkLibreOfficeExtension,
+}:
+
+{
+  zotero-libreoffice-integration = mkLibreOfficeExtension rec {
+    pname = "zotero-libreoffice-integration";
+    version = "7.0.3";
+    url = "https://archive.org/download/zotero-libre-office-integration/Zotero_LibreOffice_Integration.oxt";
+    hash = "sha256-JyVWGrvyA5jwuqzzIpksYCwD5JXt8NI6IN/jFf11YIg=";
+    meta = {
+      description = "Zotero LibreOffice integration";
+      homepage = "https://github.com/zotero/zotero-libreoffice-integration";
+      license = lib.licenses.agpl2;
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      maintainers = with lib.maintainers; [ onny ];
+    };
+  };
+
+}
diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
index d2e62f8e5c74..44f1801a859a 100644
--- a/pkgs/applications/office/libreoffice/wrapper.nix
+++ b/pkgs/applications/office/libreoffice/wrapper.nix
@@ -131,4 +131,6 @@ in runCommand "${unwrapped.name}-wrapped" {
   done
   # A symlink many users rely upon
   ln -s $out/bin/soffice $out/bin/libreoffice
+'' + lib.optionalString (withExtensions != [ ]) ''
+  ls ${extensionDir}
 '')
