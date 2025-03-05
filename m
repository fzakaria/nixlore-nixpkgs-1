From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] flow-editor: pin to zig 0.13
Date: Wed, 05 Mar 2025 02:37:12 +0000
Message-ID: <387154.patch.1cc776321f86@nixpkgs.nixlore.dev>
In-Reply-To: <387154@nixpkgs.nixlore.dev>
References: <387154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387154/commits/1cc776321f86d48fbd77a9cb65ef465ec7b42209
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flow-editor/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flow-editor/package.nix b/pkgs/by-name/fl/flow-editor/package.nix
index a5631a0bd4be..2186ffded5e0 100644
--- a/pkgs/by-name/fl/flow-editor/package.nix
+++ b/pkgs/by-name/fl/flow-editor/package.nix
@@ -17,7 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-D1pFP5tw323UJgWvLvh2sTiZG1hq5DP0FakdXEISRxs=";
   };
   postPatch = ''
-    ln -s ${callPackage ./build.zig.zon.nix { }} $ZIG_GLOBAL_CACHE_DIR/p
+    ln -s ${
+      callPackage ./build.zig.zon.nix {
+        zig = zig_0_13;
+      }
+    } $ZIG_GLOBAL_CACHE_DIR/p
   '';
 
   nativeBuildInputs = [
