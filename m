From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] {,nixos/,nixosTests/}redlib: add Guanran928 as maintainer
Date: Tue, 01 Oct 2024 14:47:05 +0000
Message-ID: <345715.patch.a2a4c87cab75@nixpkgs.nixlore.dev>
In-Reply-To: <345715@nixpkgs.nixlore.dev>
References: <345715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345715/commits/a2a4c87cab75c0043b2241887ca1897634fc68eb
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/redlib.nix | 4 ++++
 nixos/tests/redlib.nix                 | 5 ++++-
 pkgs/by-name/re/redlib/package.nix     | 5 ++++-
 3 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/redlib.nix b/nixos/modules/services/misc/redlib.nix
index d115248ba1df..9c23e556584f 100644
--- a/nixos/modules/services/misc/redlib.nix
+++ b/nixos/modules/services/misc/redlib.nix
@@ -117,4 +117,8 @@ in
       allowedTCPPorts = [ cfg.port ];
     };
   };
+
+  meta = {
+    maintainers = with lib.maintainers; [ Guanran928 ];
+  };
 }
diff --git a/nixos/tests/redlib.nix b/nixos/tests/redlib.nix
index a12a7401f57c..f6806ea8ec85 100644
--- a/nixos/tests/redlib.nix
+++ b/nixos/tests/redlib.nix
@@ -2,7 +2,10 @@ import ./make-test-python.nix (
   { lib, pkgs, ... }:
   {
     name = "redlib";
-    meta.maintainers = with lib.maintainers; [ soispha ];
+    meta.maintainers = with lib.maintainers; [
+      soispha
+      Guanran928
+    ];
 
     nodes.machine = {
       services.redlib = {
diff --git a/pkgs/by-name/re/redlib/package.nix b/pkgs/by-name/re/redlib/package.nix
index 51c80078e372..33d1a786b4ea 100644
--- a/pkgs/by-name/re/redlib/package.nix
+++ b/pkgs/by-name/re/redlib/package.nix
@@ -64,6 +64,9 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/redlib-org/redlib";
     license = lib.licenses.agpl3Only;
     mainProgram = "redlib";
-    maintainers = with lib.maintainers; [ soispha ];
+    maintainers = with lib.maintainers; [
+      soispha
+      Guanran928
+    ];
   };
 }
