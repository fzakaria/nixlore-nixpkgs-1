From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] refine: remove libadwaita'
Date: Thu, 15 May 2025 17:21:35 +0000
Message-ID: <407405.patch.2f530facddd1@nixpkgs.nixlore.dev>
In-Reply-To: <407405@nixpkgs.nixlore.dev>
References: <407405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407405/commits/2f530facddd1e102d8aa967ec45b27d7d581e4dc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/refine/package.nix | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/pkgs/by-name/re/refine/package.nix b/pkgs/by-name/re/refine/package.nix
index b7257e415063..d7f2ae27745a 100644
--- a/pkgs/by-name/re/refine/package.nix
+++ b/pkgs/by-name/re/refine/package.nix
@@ -19,20 +19,6 @@
   glib,
 }:
 
-let
-  libadwaita' = libadwaita.overrideAttrs (oldAttrs: {
-    version = "1.6.2-unstable-2025-01-02";
-    src = oldAttrs.src.override {
-      tag = null;
-      rev = "f5f0e7ce69405846a8f8bdad11cef2e2a7e99010";
-      hash = "sha256-n5RbGHtt2g627T/Tg8m3PjYIl9wfYTIcrplq1pdKAXk=";
-    };
-
-    # `test-application-window` is flaky on aarch64-linux
-    doCheck = false;
-  });
-in
-
 python3Packages.buildPythonApplication rec {
   pname = "refine";
   version = "0.5.8";
@@ -61,7 +47,7 @@ python3Packages.buildPythonApplication rec {
 
   buildInputs = [
     libxml2
-    libadwaita'
+    libadwaita
   ];
 
   dependencies =
