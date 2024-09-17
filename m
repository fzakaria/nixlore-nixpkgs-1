From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fixup! release-unfree: init
Date: Tue, 17 Sep 2024 12:35:02 +0000
Message-ID: <342529.patch.b59601bc5831@nixpkgs.nixlore.dev>
In-Reply-To: <342529@nixpkgs.nixlore.dev>
References: <342529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342529/commits/b59601bc5831823afafb75bff1d39146a84b8695
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-unfree.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/release-unfree.nix b/pkgs/top-level/release-unfree.nix
index 5a8d70e5b192..b8fc4b26a668 100644
--- a/pkgs/top-level/release-unfree.nix
+++ b/pkgs/top-level/release-unfree.nix
@@ -1,5 +1,5 @@
 /*
-    NixOS unstable packages
+    Nixpkgs unfree packages
 
     This release file is currently not tested on hydra.nixos.org
     because it requires unfree software, but it is tested by
@@ -91,12 +91,12 @@ let
     (isUnfree pkg)
     && (isSource pkg)
     && (canSubstituteSrc pkg)
+    && (isNotCudaPackage attrPath)
     && (
-      if full then
-        true
-      else
-        # By default we also filter for these things
-        (isNotCudaPackage attrPath) && (isNotLinuxKernel attrPath)
+      full
+      ||
+        # We only build these heavy packages on releases
+        (isNotLinuxKernel attrPath)
     );
 
   packages = packagesWith "" cond pkgs;
