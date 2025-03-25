From: "r14c" <hello@r14c.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] better use of helpers
Date: Tue, 25 Mar 2025 19:09:01 +0000
Message-ID: <393168.patch.ce21db9567c6@nixpkgs.nixlore.dev>
In-Reply-To: <393168@nixpkgs.nixlore.dev>
References: <393168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393168/commits/ce21db9567c6636e57545ea70dea9c814890dd07
X-GitHub-Login: r14c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/chicken/5/overrides.nix         | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index d70592be7107..abacbb68b815 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -317,20 +317,17 @@ in
       ]))
       old
     )
-    // {
-      # hyperscene re-exports symbols from deps
-      propagatedBuildInputs = [
-        chickenEggs.glfw3
-        chickenEggs.glls
-        chickenEggs.gl-type
-        chickenEggs.hyperscene
-        chickenEggs.noise
-        chickenEggs.hyperscene
-        chickenEggs.soil
-        chickenEggs.srfi-18
-        chickenEggs.bitstring
-      ];
-    };
+    // (addToPropagatedBuildInputs (with chickenEggs; [
+      glfw3
+      glls
+      gl-type
+      hyperscene
+      noise
+      hyperscene
+      soil
+      srfi-18
+      bitstring
+    ]) old);
   iup = broken;
   kiwi = broken;
   lmdb-ht = broken;
