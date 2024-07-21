From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] b3sum: move to by-name
Date: Sun, 21 Jul 2024 19:03:42 +0000
Message-ID: <328965.patch.46105631a7f3@nixpkgs.nixlore.dev>
In-Reply-To: <328965@nixpkgs.nixlore.dev>
References: <328965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328965/commits/46105631a7f3ac626e8c804e4420b52afae5cc3f
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/b3/b3sum/package.nix     | 32 +++++++++++++++++++++++++++
 pkgs/tools/security/b3sum/default.nix | 32 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/b3/b3sum/package.nix
 delete mode 100644 pkgs/tools/security/b3sum/default.nix

diff --git a/pkgs/by-name/b3/b3sum/package.nix b/pkgs/by-name/b3/b3sum/package.nix
new file mode 100644
index 000000000000..1a2580bd1d9f
--- /dev/null
+++ b/pkgs/by-name/b3/b3sum/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchCrate,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "b3sum";
+  version = "1.5.3";
+
+  src = fetchCrate {
+    inherit version pname;
+    hash = "sha256-wyr5LuFn3yRPJCyNfLT1Vgn6Sz1U4VNo0nppJrqE7IY=";
+  };
+
+  cargoHash = "sha256-v2sQKZ0DG08MDLho8fQ8O7fiNu+kxZB1sPNMgF5W2HA=";
+
+  meta = {
+    description = "BLAKE3 cryptographic hash function";
+    mainProgram = "b3sum";
+    homepage = "https://github.com/BLAKE3-team/BLAKE3/";
+    maintainers = with lib.maintainers; [
+      fpletz
+      ivan
+    ];
+    license = with lib.licenses; [
+      cc0
+      asl20
+    ];
+    changelog = "https://github.com/BLAKE3-team/BLAKE3/releases/tag/${version}";
+  };
+}
diff --git a/pkgs/tools/security/b3sum/default.nix b/pkgs/tools/security/b3sum/default.nix
deleted file mode 100644
index 1a2580bd1d9f..000000000000
--- a/pkgs/tools/security/b3sum/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  fetchCrate,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "b3sum";
-  version = "1.5.3";
-
-  src = fetchCrate {
-    inherit version pname;
-    hash = "sha256-wyr5LuFn3yRPJCyNfLT1Vgn6Sz1U4VNo0nppJrqE7IY=";
-  };
-
-  cargoHash = "sha256-v2sQKZ0DG08MDLho8fQ8O7fiNu+kxZB1sPNMgF5W2HA=";
-
-  meta = {
-    description = "BLAKE3 cryptographic hash function";
-    mainProgram = "b3sum";
-    homepage = "https://github.com/BLAKE3-team/BLAKE3/";
-    maintainers = with lib.maintainers; [
-      fpletz
-      ivan
-    ];
-    license = with lib.licenses; [
-      cc0
-      asl20
-    ];
-    changelog = "https://github.com/BLAKE3-team/BLAKE3/releases/tag/${version}";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cad427f99100..ac25658544c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4121,8 +4121,6 @@ with pkgs;
     libssl = openssl;
   };
 
-  b3sum = callPackage ../tools/security/b3sum { };
-
   backblaze-b2 = callPackage ../development/tools/backblaze-b2 { };
 
   bandwhich = callPackage ../tools/networking/bandwhich {
