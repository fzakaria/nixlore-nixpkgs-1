From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashFHS: bypass by-name check
Date: Wed, 19 Feb 2025 09:01:25 +0000
Message-ID: <383280.patch.957ef503c525@nixpkgs.nixlore.dev>
In-Reply-To: <383280@nixpkgs.nixlore.dev>
References: <383280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383280/commits/957ef503c525c138c1d0d1c12d440b7b7a0be7b0
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 64165d8b45a1..1f5284ae8636 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5542,9 +5542,12 @@ with pkgs;
   });
   # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
   bashInteractive = bash;
-  bashFHS = callPackage ../shells/bash/5.nix {
-    forFHSEnv = true;
-  };
+  inherit
+  ({
+    bashFHS = callPackage ../shells/bash/5.nix {
+      forFHSEnv = true;
+    };
+  }) bashFHS;
   bashInteractiveFHS = bashFHS;
 
   carapace = callPackage ../shells/carapace {
