From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] k3s_1_28: init 1.28.3+k3s2
Date: Mon, 27 Nov 2023 14:37:07 +0000
Message-ID: <270426.patch.71542500a8b2@nixpkgs.nixlore.dev>
In-Reply-To: <270426@nixpkgs.nixlore.dev>
References: <270426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270426/commits/71542500a8b2c4eaaeb1f128420f053d83d0a1ad
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/k3s-io/k3s/releases/tag/v1.28.3%2Bk3s2

Changelog: https://github.com/kubernetes/kubernetes/blob/master/CHANGELOG/CHANGELOG-1.28.md#changelog-since-v1283
---
 .../networking/cluster/k3s/1_28/chart-versions.nix | 10 ++++++++++
 .../networking/cluster/k3s/1_28/versions.nix       | 14 ++++++++++++++
 .../networking/cluster/k3s/default.nix             |  4 ++++
 pkgs/top-level/all-packages.nix                    |  2 +-
 4 files changed, 29 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/cluster/k3s/1_28/chart-versions.nix
 create mode 100644 pkgs/applications/networking/cluster/k3s/1_28/versions.nix

diff --git a/pkgs/applications/networking/cluster/k3s/1_28/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_28/chart-versions.nix
new file mode 100644
index 000000000000..e7a670e2f7e6
--- /dev/null
+++ b/pkgs/applications/networking/cluster/k3s/1_28/chart-versions.nix
@@ -0,0 +1,10 @@
+{
+    traefik-crd  = {
+        url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-25.0.2+up25.0.0.tgz";
+        sha256 = "sha256-mN0YZ3Nh3328IZM5eNipu5f+nHM4lj4EOe73W6z+z0s=";
+    };
+    traefik = {
+        url = "https://k3s.io/k3s-charts/assets/traefik/traefik-25.0.2+up25.0.0.tgz";
+        sha256 = "sha256-Cd1GEefl0dC9Vd1zh/EECnJFCmJ82TzyWnU2bGkKNr0=";
+    };
+}
diff --git a/pkgs/applications/networking/cluster/k3s/1_28/versions.nix b/pkgs/applications/networking/cluster/k3s/1_28/versions.nix
new file mode 100644
index 000000000000..83e07ca9d67c
--- /dev/null
+++ b/pkgs/applications/networking/cluster/k3s/1_28/versions.nix
@@ -0,0 +1,14 @@
+{
+  k3sVersion = "1.28.3+k3s2";
+  k3sCommit = "bbafb86e91ae3682a1811119d136203957df9061";
+  k3sRepoSha256 = "sha256-01uPKa3/d6awr44bqS0YlYMI38q33GHJo2K4ZS76c20=";
+  k3sVendorHash = "sha256-DHj2rFc/ZX22uvr3HuZr0EvM2gbZSndPtNa5FYqv08o=";
+  chartVersions = import ./chart-versions.nix;
+  k3sRootVersion = "0.12.2";
+  k3sRootSha256 = "sha256-M7Gkaq1I71HIjrNKousjWlN1GLunvqlriRaDMvK2Xr4=";
+  k3sCNIVersion = "1.3.0-k3s1";
+  k3sCNISha256 = "sha256-WyWWWo/RVfx60vaPI03BVsxVQqd9AP1i0tC2zclLqn4=";
+  containerdVersion = "1.7.7-k3s1";
+  containerdSha256 = "sha256-shM8wJgMzSE6jrMADoG89lNAR2lBKj/6AzoMppZTvSE=";
+  criCtlVersion = "1.26.0-rc.0-k3s1";
+}
diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
index e2ba162b7581..3a17e4a464a1 100644
--- a/pkgs/applications/networking/cluster/k3s/default.nix
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -20,4 +20,8 @@ in
   k3s_1_27 = common ((import ./1_27/versions.nix) // {
     updateScript = [ ./update-script.sh "27" ];
   }) extraArgs;
+
+  k3s_1_28 = common ((import ./1_28/versions.nix) // {
+    updateScript = [ ./update-script.sh "28" ];
+  }) extraArgs;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb7c260611a5..2c1189d70cef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33026,7 +33026,7 @@ with pkgs;
   };
   inherit (callPackage ../applications/networking/cluster/k3s {
     buildGoModule = buildGo120Module;
-  }) k3s_1_26 k3s_1_27;
+  }) k3s_1_26 k3s_1_27 k3s_1_28;
   k3s = k3s_1_27;
 
   k3sup = callPackage ../applications/networking/cluster/k3sup { };
