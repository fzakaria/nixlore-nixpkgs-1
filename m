From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/systems/architectures: Define generic ARM64 inferiors
Date: Sun, 13 Oct 2024 13:52:03 +0000
Message-ID: <348267.patch.7786e022edb5@nixpkgs.nixlore.dev>
In-Reply-To: <348267@nixpkgs.nixlore.dev>
References: <348267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348267/commits/7786e022edb59cc0fd57961b2e5e52ec309a0269
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/architectures.nix | 35 ++++++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
index e4f67e3d8e9f..47576cf1da95 100644
--- a/lib/systems/architectures.nix
+++ b/lib/systems/architectures.nix
@@ -426,11 +426,44 @@ rec {
     );
     znver5 = [ "znver4" ] ++ inferiors.znver4;
 
+    # ARM64 (AArch64)
+    armv8-a = [ ];
+    "armv8.1-a" = [ "armv8-a" ];
+    "armv8.2-a" = [ "armv8.1-a" ] ++ inferiors."armv8.1-a";
+    "armv8.3-a" = [ "armv8.2-a" ] ++ inferiors."armv8.2-a";
+    "armv8.4-a" = [ "armv8.3-a" ] ++ inferiors."armv8.3-a";
+    "armv8.5-a" = [ "armv8.4-a" ] ++ inferiors."armv8.4-a";
+    "armv8.6-a" = [ "armv8.5-a" ] ++ inferiors."armv8.5-a";
+    "armv8.7-a" = [ "armv8.6-a" ] ++ inferiors."armv8.6-a";
+    "armv8.8-a" = [ "armv8.7-a" ] ++ inferiors."armv8.7-a";
+    "armv8.9-a" = [ "armv8.8-a" ] ++ inferiors."armv8.8-a";
+    armv9-a = [ "armv8.5-a" ] ++ inferiors."armv8.5-a";
+    "armv9.1-a" = [
+      "armv9-a"
+      "armv8.6-a"
+    ] ++ inferiors."armv8.6-a";
+    "armv9.2-a" = lib.unique (
+      [
+        "armv9.1-a"
+        "armv8.7-a"
+      ]
+      ++ inferiors."armv9.1-a"
+      ++ inferiors."armv8.7-a"
+    );
+    "armv9.3-a" = lib.unique (
+      [
+        "armv9.2-a"
+        "armv8.8-a"
+      ]
+      ++ inferiors."armv9.2-a"
+      ++ inferiors."armv8.8-a"
+    );
+    "armv9.4-a" = [ "armv9.3-a" ] ++ inferiors."armv9.3-a";
+
     # other
     armv5te = [ ];
     armv6 = [ ];
     armv7-a = [ ];
-    armv8-a = [ ];
     mips32 = [ ];
     loongson2f = [ ];
   };
