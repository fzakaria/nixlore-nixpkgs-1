From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] ncdu: pin to zig 0.13
Date: Wed, 05 Mar 2025 02:37:07 +0000
Message-ID: <387154.patch.7b9b602322d3@nixpkgs.nixlore.dev>
In-Reply-To: <387154@nixpkgs.nixlore.dev>
References: <387154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387154/commits/7b9b602322d35a2769beadb16d93eaffb588caad
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ncdu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/ncdu/default.nix b/pkgs/tools/misc/ncdu/default.nix
index 719d899e83bd..a0a724834b2b 100644
--- a/pkgs/tools/misc/ncdu/default.nix
+++ b/pkgs/tools/misc/ncdu/default.nix
@@ -4,7 +4,7 @@
   fetchurl,
   ncurses,
   pkg-config,
-  zig,
+  zig_0_13,
   zstd,
   installShellFiles,
   testers,
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    zig.hook
+    zig_0_13.hook
     installShellFiles
     pkg-config
   ];
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
       pSub
       rodrgz
     ];
-    inherit (zig.meta) platforms;
+    inherit (zig_0_13.meta) platforms;
     mainProgram = "ncdu";
   };
 })
