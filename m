From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s_1_28: mark as vulnerable/insecure due to EOL on 2024-10-28
Date: Thu, 09 Jan 2025 15:45:58 +0000
Message-ID: <372410.patch.91db0adfafea@nixpkgs.nixlore.dev>
In-Reply-To: <372410@nixpkgs.nixlore.dev>
References: <372410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372410/commits/91db0adfafeab94b81a6b225ad1a3d35e7b376ac
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More information: https://www.suse.com/lifecycle#k3s
---
 .../networking/cluster/k3s/default.nix        | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
index 59fd6b1be344..eb4c2f7b1675 100644
--- a/pkgs/applications/networking/cluster/k3s/default.nix
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -13,15 +13,21 @@ let
 in
 {
   # 1_28 can be built with the same builder as 1_30
-  k3s_1_28 = common (
-    (import ./1_28/versions.nix)
-    // {
-      updateScript = [
-        ./update-script.sh
-        "28"
-      ];
-    }
-  ) extraArgs;
+  k3s_1_28 =
+    (common (
+      (import ./1_28/versions.nix)
+      // {
+        updateScript = [
+          ./update-script.sh
+          "28"
+        ];
+      }
+    ) extraArgs).overrideAttrs
+      {
+        meta.knownVulnerabilities = [
+          "k3s_1_28 has reached end-of-life on 2024-10-28. See https://www.suse.com/lifecycle#k3s"
+        ];
+      };
 
   # 1_29 can be built with the same builder as 1_30
   k3s_1_29 = common (
