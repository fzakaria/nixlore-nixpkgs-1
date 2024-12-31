From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sbclPackages.{cl-freeimage,clinch-freeimage}: mark broken on darwin
Date: Tue, 31 Dec 2024 20:02:04 +0000
Message-ID: <369766.patch.41dadef9f2bb@nixpkgs.nixlore.dev>
In-Reply-To: <369766@nixpkgs.nixlore.dev>
References: <369766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369766/commits/41dadef9f2bb8c4a023226187f405186c7af0a73
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/imported.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/lisp-modules/imported.nix b/pkgs/development/lisp-modules/imported.nix
index fb4b99e34c54..c1e3f1dbe626 100644
--- a/pkgs/development/lisp-modules/imported.nix
+++ b/pkgs/development/lisp-modules/imported.nix
@@ -6,6 +6,7 @@
   lib,
   fetchzip,
   build-asdf-system,
+  stdenv,
   ...
 }:
 
@@ -15920,6 +15921,8 @@ lib.makeScope pkgs.newScope (self: {
       lispLibs = [ (getAttr "cffi" self) ];
       meta = {
         hydraPlatforms = [ ];
+        # darwin cannot find libpango.dylib
+        broken = stdenv.isDarwin;
       };
     }
   );
@@ -39537,6 +39540,8 @@ lib.makeScope pkgs.newScope (self: {
       ];
       meta = {
         hydraPlatforms = [ ];
+        # darwin cannot find libpango.dylib
+        broken = stdenv.isDarwin;
       };
     }
   );
