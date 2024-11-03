From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rhino: add update script
Date: Sun, 03 Nov 2024 00:46:48 +0000
Message-ID: <353254.patch.c72c384377ca@nixpkgs.nixlore.dev>
In-Reply-To: <353254@nixpkgs.nixlore.dev>
References: <353254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353254/commits/c72c384377ca67070d1ff2b673f02c538d139ca4
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhino/package.nix | 4 ++++
 pkgs/by-name/rh/rhino/update.sh   | 6 ++++++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/by-name/rh/rhino/update.sh

diff --git a/pkgs/by-name/rh/rhino/package.nix b/pkgs/by-name/rh/rhino/package.nix
index 9a8dbf7b2009..ef272295e99b 100644
--- a/pkgs/by-name/rh/rhino/package.nix
+++ b/pkgs/by-name/rh/rhino/package.nix
@@ -55,6 +55,10 @@ stdenv.mkDerivation rec {
       --add-flags "-jar $out/share/java/rhino-${version}.jar"
   '';
 
+  passthru = {
+    updateScript = ./update.sh;
+  };
+
   meta = with lib; {
     description = "Implementation of JavaScript written in Java";
     longDescription = ''
diff --git a/pkgs/by-name/rh/rhino/update.sh b/pkgs/by-name/rh/rhino/update.sh
new file mode 100644
index 000000000000..aaa0a8176b5e
--- /dev/null
+++ b/pkgs/by-name/rh/rhino/update.sh
@@ -0,0 +1,6 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+# shellcheck shell=bash
+
+nix-update rhino
+"$(nix-build -A rhino.mitmCache.updateScript)"
