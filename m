From: "r14c" <hello@r14c.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fix hyperscene overrides
Date: Tue, 25 Mar 2025 19:08:58 +0000
Message-ID: <393168.patch.9d394e5563a2@nixpkgs.nixlore.dev>
In-Reply-To: <393168@nixpkgs.nixlore.dev>
References: <393168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393168/commits/9d394e5563a22f5085943b61b91204f92c359ecf
X-GitHub-Login: r14c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/chicken/5/overrides.nix         | 25 ++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index 9f2570038e1f..f8b3864a692f 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -289,7 +289,30 @@ in
   chicken-doc-admin = broken;
   coops-utils = broken;
   crypt = broken;
-  hypergiant = broken;
+  hypergiant =
+    old:
+    (
+      (addToBuildInputsWithPkgConfig (
+        [
+          pkgs.libepoxy
+        ]
+      ))
+      old
+    )
+    // {
+      # hyperscene re-exports symbols from deps
+      propagatedBuildInputs = [
+        chickenEggs.glfw3
+        chickenEggs.glls
+        chickenEggs.gl-type
+        chickenEggs.hyperscene
+        chickenEggs.noise
+        chickenEggs.hyperscene
+        chickenEggs.soil
+        chickenEggs.srfi-18
+        chickenEggs.bitstring
+      ];
+    };
   iup = broken;
   kiwi = broken;
   lmdb-ht = broken;
