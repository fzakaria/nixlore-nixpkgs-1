From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fixup! release-unfree: init
Date: Tue, 17 Sep 2024 12:35:03 +0000
Message-ID: <342529.patch.0632ba36d5fc@nixpkgs.nixlore.dev>
In-Reply-To: <342529@nixpkgs.nixlore.dev>
References: <342529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342529/commits/0632ba36d5fceeef31b1600a9ef8ed7eb6379f3d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-unfree.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/release-unfree.nix b/pkgs/top-level/release-unfree.nix
index b8fc4b26a668..e4ead81e94ea 100644
--- a/pkgs/top-level/release-unfree.nix
+++ b/pkgs/top-level/release-unfree.nix
@@ -1,11 +1,17 @@
 /*
-    Nixpkgs unfree packages
+    Nixpkgs unfree packages.
 
-    This release file is currently not tested on hydra.nixos.org
-    because it requires unfree software, but it is tested by
-    <https://hydra.nix-community.org/jobset/nixpkgs/unfree>.
+    This release file MUST NOT be used by <https://hydra.nixos.org>. Please
+    check with your lawyers before using this file.
 
-    Cf. https://github.com/nix-community/infra/pull/1406
+    This file is used by the sister nix-community project. Our intent is to
+    test all the code paths of nixpkgs. To contact us, send an email to
+    <admin@nix-community.org>
+
+    See also:
+
+    * <https://hydra.nix-community.org/jobset/nixpkgs/unfree>
+    * <https://github.com/nix-community/infra/pull/1406>
 
     Test for example like this:
 
@@ -48,7 +54,7 @@ let
     lib.mapAttrs (
       name: value:
       let
-        attrPath = "${prefix}.${name}";
+        attrPath = if prefix == "" then name else "${prefix}.${name}";
         res = builtins.tryEval (
           if lib.isDerivation value then
             lib.optionals (cond attrPath value) (
@@ -91,12 +97,11 @@ let
     (isUnfree pkg)
     && (isSource pkg)
     && (canSubstituteSrc pkg)
-    && (isNotCudaPackage attrPath)
     && (
       full
       ||
         # We only build these heavy packages on releases
-        (isNotLinuxKernel attrPath)
+        ((isNotCudaPackage attrPath) && (isNotLinuxKernel attrPath))
     );
 
   packages = packagesWith "" cond pkgs;
