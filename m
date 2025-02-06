From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] rke2_1_29: init at 1.29.13+rke2r1
Date: Thu, 06 Feb 2025 14:01:08 +0000
Message-ID: <379844.patch.100f55f53f90@nixpkgs.nixlore.dev>
In-Reply-To: <379844@nixpkgs.nixlore.dev>
References: <379844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379844/commits/100f55f53f9004923c645a33f216773f687b51bc
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.29.13%2Brke2r1
---
 .../networking/cluster/rke2/1_29/versions.nix         | 11 +++++++++++
 pkgs/applications/networking/cluster/rke2/default.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix                       |  2 +-
 3 files changed, 22 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/cluster/rke2/1_29/versions.nix

diff --git a/pkgs/applications/networking/cluster/rke2/1_29/versions.nix b/pkgs/applications/networking/cluster/rke2/1_29/versions.nix
new file mode 100644
index 000000000000..64f32eaeee5c
--- /dev/null
+++ b/pkgs/applications/networking/cluster/rke2/1_29/versions.nix
@@ -0,0 +1,11 @@
+{
+  rke2Version = "1.29.13+rke2r1";
+  rke2Commit = "00803ef95072be9d13b6e52a56fa9b6d9e7b0a51";
+  rke2TarballHash = "sha256-1OphaTrEU2MvV0kdEyxomRGgbl/YSVikcYtLuL3QnBI=";
+  rke2VendorHash = "sha256-6XczvyQMqYqHHu+cSsmXsi7zMG128ZwiAHr482qQqpI=";
+  k8sImageTag = "v1.29.13-rke2r1-build20250117";
+  etcdVersion = "v3.5.16-k3s1-build20241106";
+  pauseVersion = "3.6";
+  ccmVersion = "v1.29.10-0.20241016053521-9510ac25fefb-build20241016";
+  dockerizedVersion = "v1.29.13-rke2r1";
+}
diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index 52b64b5a7aa2..743eabded0c6 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -5,6 +5,16 @@ let
   extraArgs = builtins.removeAttrs args [ "callPackage" ];
 in
 {
+  rke2_1_29 = common (
+    (import ./1_29/versions.nix)
+    // {
+      updateScript = [
+        ./update-script.sh
+        "29"
+      ];
+    }
+  ) extraArgs;
+
   rke2_stable = common (
     (import ./stable/versions.nix)
     // {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b4ced5e0dec..a5cd96b1265f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14996,7 +14996,7 @@ with pkgs;
   else
     callPackage ../applications/networking/instant-messengers/ripcord/darwin.nix { };
 
-  inherit (callPackage ../applications/networking/cluster/rke2 { }) rke2_stable rke2_latest;
+  inherit (callPackage ../applications/networking/cluster/rke2 { }) rke2_1_29 rke2_stable rke2_latest;
   rke2 = rke2_stable;
 
   rofi-unwrapped = callPackage ../applications/misc/rofi { };
