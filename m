From: "Mogeko" <zhengjunyi@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2_stable: 1.28.11+rke2r1 -> 1.30.4+rke2r1
Date: Sun, 01 Sep 2024 05:24:13 +0000
Message-ID: <338745.patch.96283678b647@nixpkgs.nixlore.dev>
In-Reply-To: <338745@nixpkgs.nixlore.dev>
References: <338745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338745/commits/96283678b647cd7b4d5d77f1176ffc52e269cde4
X-GitHub-Login: mogeko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/rke2/stable/versions.nix           | 18 +++++++++---------
 pkgs/top-level/all-packages.nix                |  6 +-----
 2 files changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/stable/versions.nix b/pkgs/applications/networking/cluster/rke2/stable/versions.nix
index 58b0eb57b80c..ee2c9ceebc1f 100644
--- a/pkgs/applications/networking/cluster/rke2/stable/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/stable/versions.nix
@@ -1,14 +1,14 @@
 {
-  rke2Version = "1.28.11+rke2r1";
-  rke2RepoSha256 = "1mkl7mnlsq2j9n610jnr9545hq6ilr5sdg8jxjxjbk9lnmmbvrm1";
-  rke2Commit = "6b12d7a783238b72da8450fa1b6ec587cebb79ed";
-  rke2VendorHash = "sha256-VenNSaa86nbhrFYzXPbj0fxbDlrIu6pxqMo+HPDuUxs=";
-  k8sVersion = "v1.28.11";
-  k8sImageTag = "v1.28.11-rke2r1-build20240619";
+  rke2Version = "1.30.4+rke2r1";
+  rke2RepoSha256 = "1daxs8gxy775qn1yrf7zh77cyaj3nn3qlwj0vjqfpbv1gpkimfyi";
+  rke2Commit = "9517eea519b780e154dd791c555c698e84a0e5cd";
+  rke2VendorHash = "sha256-Q+Wt4Hyp6VyxfCXNsRQMyAo0QCGWhnY9tcV/NQrrSEY=";
+  k8sVersion = "v1.30.4";
+  k8sImageTag = "v1.30.4-rke2r1-build20240815";
   etcdVersion = "v3.5.13-k3s1";
   pauseVersion = "3.6";
   ccmVersion = "v1.29.3-build20240515";
-  dockerizedVersion = "v1.28.11-rke2r1";
-  golangVersion = "go1.21.11";
-  eol = "2024-10-28";
+  dockerizedVersion = "v1.30.4-dev.877838a0-dirty";
+  golangVersion = "go1.22.5";
+  eol = "2025-06-28";
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1352af0af5c4..a2b7718dfa37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33106,11 +33106,7 @@ with pkgs;
 
   rke = callPackage ../applications/networking/cluster/rke { };
 
-  inherit (callPackage ../applications/networking/cluster/rke2 {
-    buildGoModule = buildGo121Module;
-    go = go_1_21;
-  }) rke2_stable;
-  inherit (callPackage ../applications/networking/cluster/rke2 { }) rke2_latest rke2_testing;
+  inherit (callPackage ../applications/networking/cluster/rke2 { }) rke2_stable rke2_latest rke2_testing;
   rke2 = rke2_stable;
 
   rocketchat-desktop = callPackage ../applications/networking/instant-messengers/rocketchat-desktop { };
