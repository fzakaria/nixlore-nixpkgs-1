From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] liborcus: enable tests and parallel builds
Date: Fri, 07 Feb 2025 09:38:27 +0000
Message-ID: <380041.patch.ee6ca62b12be@nixpkgs.nixlore.dev>
In-Reply-To: <380041@nixpkgs.nixlore.dev>
References: <380041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380041/commits/ee6ca62b12becac9ae0fff31689a889c92ea7885
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liborcus/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/li/liborcus/package.nix b/pkgs/by-name/li/liborcus/package.nix
index 2a4a0910caa9..d50b469fc91e 100644
--- a/pkgs/by-name/li/liborcus/package.nix
+++ b/pkgs/by-name/li/liborcus/package.nix
@@ -36,7 +36,25 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
+  preCheck =
+    ''
+      patchShebangs test/python
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      export DYLD_LIBRARY_PATH=$DYLD_LIBRARY_PATH''${DYLD_LIBRARY_PATH:+:}${
+        lib.concatMapStringsSep ":" (d: "$(pwd)/src/${d}/.libs") [
+          "liborcus"
+          "parser"
+          "python"
+          "spreadsheet"
+        ]
+      }
+    '';
+
   strictDeps = true;
+  doCheck = true;
+  enableParallelBuilding = true;
+  enableParallelChecking = true;
 
   meta = with lib; {
     description = "Collection of parsers and import filters for spreadsheet documents";
