From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] darwin.signingUtils: unbreak when __structuredAttrs is enabled
Date: Fri, 16 May 2025 03:15:36 +0000
Message-ID: <407515.patch.cb19e255685d@nixpkgs.nixlore.dev>
In-Reply-To: <407515@nixpkgs.nixlore.dev>
References: <407515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407515/commits/cb19e255685d8148ba0227c39dcc1757f31a7926
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5d0613447576bdc7cf256a5011f2f1b8b40199fd)
---
 pkgs/os-specific/darwin/signing-utils/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/signing-utils/default.nix b/pkgs/os-specific/darwin/signing-utils/default.nix
index 9cfe99213216..4ac28e120350 100644
--- a/pkgs/os-specific/darwin/signing-utils/default.nix
+++ b/pkgs/os-specific/darwin/signing-utils/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation {
   '';
 
   # Substituted variables
-  inherit sigtool;
-  codesignAllocate = "${cctools}/bin/${cctools.targetPrefix}codesign_allocate";
+  env = {
+    inherit sigtool;
+    codesignAllocate = "${cctools}/bin/${cctools.targetPrefix}codesign_allocate";
+  };
 }
