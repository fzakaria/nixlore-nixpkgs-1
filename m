From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] k3s_1_29: mark as insecure due to EOL on 2025-02-28
Date: Mon, 05 May 2025 11:21:17 +0000
Message-ID: <404343.patch.2e03a19041d5@nixpkgs.nixlore.dev>
In-Reply-To: <404343@nixpkgs.nixlore.dev>
References: <404343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404343/commits/2e03a19041d5bd1261925a99f076910fccae0718
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.suse.com/lifecycle#k3s
---
 .../networking/cluster/k3s/default.nix        | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
index eb4c2f7b1675..2e44311d130f 100644
--- a/pkgs/applications/networking/cluster/k3s/default.nix
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -30,15 +30,21 @@ in
       };
 
   # 1_29 can be built with the same builder as 1_30
-  k3s_1_29 = common (
-    (import ./1_29/versions.nix)
-    // {
-      updateScript = [
-        ./update-script.sh
-        "29"
-      ];
-    }
-  ) extraArgs;
+  k3s_1_29 =
+    (common (
+      (import ./1_29/versions.nix)
+      // {
+        updateScript = [
+          ./update-script.sh
+          "29"
+        ];
+      }
+    ) extraArgs).overrideAttrs
+      {
+        meta.knownVulnerabilities = [
+          "k3s_1_29 has reached end-of-life on 2025-02-28. See https://www.suse.com/lifecycle#k3s"
+        ];
+      };
 
   k3s_1_30 = common (
     (import ./1_30/versions.nix)
