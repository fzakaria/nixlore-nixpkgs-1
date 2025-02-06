From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] rke2_1_30: init at 1.30.9+rke2r1
Date: Thu, 06 Feb 2025 14:01:09 +0000
Message-ID: <379844.patch.cdd299930eb1@nixpkgs.nixlore.dev>
In-Reply-To: <379844@nixpkgs.nixlore.dev>
References: <379844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379844/commits/cdd299930eb15578f64a9eeea13b1c3551a032d4
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.30.9%2Brke2r1
---
 .../networking/cluster/rke2/1_30/versions.nix         | 11 +++++++++++
 pkgs/applications/networking/cluster/rke2/default.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix                       |  7 ++++++-
 3 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/cluster/rke2/1_30/versions.nix

diff --git a/pkgs/applications/networking/cluster/rke2/1_30/versions.nix b/pkgs/applications/networking/cluster/rke2/1_30/versions.nix
new file mode 100644
index 000000000000..8ff0e4f20431
--- /dev/null
+++ b/pkgs/applications/networking/cluster/rke2/1_30/versions.nix
@@ -0,0 +1,11 @@
+{
+  rke2Version = "1.30.9+rke2r1";
+  rke2Commit = "bfd23524f32a4d9fa6f19ab58a2d47572e56f813";
+  rke2TarballHash = "sha256-/WVKmK9ZackY9ULST0zFi/RRwA4ZR3u1DXULWTc6G3o=";
+  rke2VendorHash = "sha256-kghiYswm3s7bILGp8t452jx84MY73EF9OTaWdncFr34=";
+  k8sImageTag = "v1.30.9-rke2r1-build20250116";
+  etcdVersion = "v3.5.16-k3s1-build20241106";
+  pauseVersion = "3.6";
+  ccmVersion = "v1.30.6-0.20241016053533-5ec454f50e7a-build20241016";
+  dockerizedVersion = "v1.30.9-rke2r1";
+}
diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index 743eabded0c6..addbe86ef0fc 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -15,6 +15,16 @@ in
     }
   ) extraArgs;
 
+  rke2_1_30 = common (
+    (import ./1_30/versions.nix)
+    // {
+      updateScript = [
+        ./update-script.sh
+        "30"
+      ];
+    }
+  ) extraArgs;
+
   rke2_stable = common (
     (import ./stable/versions.nix)
     // {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5cd96b1265f..9d109f769c65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14996,7 +14996,12 @@ with pkgs;
   else
     callPackage ../applications/networking/instant-messengers/ripcord/darwin.nix { };
 
-  inherit (callPackage ../applications/networking/cluster/rke2 { }) rke2_1_29 rke2_stable rke2_latest;
+  inherit (callPackage ../applications/networking/cluster/rke2 { })
+    rke2_1_29
+    rke2_1_30
+    rke2_stable
+    rke2_latest
+    ;
   rke2 = rke2_stable;
 
   rofi-unwrapped = callPackage ../applications/misc/rofi { };
