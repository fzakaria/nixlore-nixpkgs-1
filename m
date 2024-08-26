From: "mrflos" <mrflos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix(yeswiki): dump to latest version and improve package
Date: Mon, 26 Aug 2024 08:32:55 +0000
Message-ID: <337419.patch.a9493c5649f3@nixpkgs.nixlore.dev>
In-Reply-To: <337419@nixpkgs.nixlore.dev>
References: <337419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337419/commits/a9493c5649f34384b8e468c1255453fdad118999
X-GitHub-Login: mrflos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yeswiki/package.nix | 55 +++++++++++++++++++++--------
 1 file changed, 40 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ye/yeswiki/package.nix b/pkgs/by-name/ye/yeswiki/package.nix
index 0e0562eaf52a..cfeb0805687a 100644
--- a/pkgs/by-name/ye/yeswiki/package.nix
+++ b/pkgs/by-name/ye/yeswiki/package.nix
@@ -1,27 +1,52 @@
 {
-  stdenv,
+  lib,
   fetchurl,
+  stdenv,
   unzip,
+  writeText,
 }:
 let
-  version = "4.4.2";
-in stdenv.mkDerivation {
   pname = "yeswiki";
-  inherit version;
+  version = "4.4.4";
+  channel = "doryphore";
+in
+stdenv.mkDerivation {
+  inherit pname channel version;
 
   src = fetchurl {
-    url = "https://repository.yeswiki.net/doryphore/yeswiki-doryphore-${version}.zip";
-    hash = "sha256-TNiVBragEnLkMTu/Op6sCFsk9wWXUQ2GUPqmWgPV/vk=";
+    url = "https://repository.yeswiki.net/${channel}/${pname}-${channel}-${version}.zip";
+    sha256 = "sha256-1gtDYdlEnk+RSYElE47lb2AgC1oGPmdBwVd3L4goHec=";
   };
 
-  nativeBuildInputs = [
-    unzip
-  ];
+  nativeBuildInputs = [ unzip ];
+
+  installPhase =
+    let
+      localConfig = writeText "wakka.config.php" ''
+        <?php
+          return require(getenv('YESWIKI_CONFIG'));
+        ?>
+      '';
+    in
+    ''
+      runHook preInstall
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/
-    cp -R . $out/
-    runHook postInstall
-  '';
+      mkdir -p $out/
+      cp -R . $out/
+      cp ${localConfig} $out/wakka.config.php
+      cd $out
+
+      runHook postInstall
+    '';
+
+  meta = with lib; {
+    description = "Publish, edit and share your content with a user-friendly tool for building collaborative platforms";
+    license = licenses.agpl3Plus;
+    homepage = "https://www.yeswiki.net";
+    maintainers = with maintainers; [
+      ppom
+      mrflos
+    ];
+    platforms = platforms.all;
+  };
 }
