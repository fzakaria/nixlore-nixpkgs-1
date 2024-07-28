From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2: fix passthru.tests so that tests are actually run
Date: Sun, 28 Jul 2024 13:02:21 +0000
Message-ID: <330640.patch.c3eb3bf2cd18@nixpkgs.nixlore.dev>
In-Reply-To: <330640@nixpkgs.nixlore.dev>
References: <330640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330640/commits/c3eb3bf2cd18b92955d3ca903e9e73205a2b9ab4
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assign tests for the corresponding package in
`passthru.tests` instead of just inheriting
`nixosTests.rke2`. This should also fix the problem
that none of the tests is actually build when calling
`nix-build -A rke2.tests`.
---
 pkgs/applications/networking/cluster/rke2/builder.nix     | 8 ++++----
 .../networking/cluster/rke2/latest/versions.nix           | 1 +
 .../networking/cluster/rke2/stable/versions.nix           | 1 +
 .../networking/cluster/rke2/testing/versions.nix          | 1 +
 .../applications/networking/cluster/rke2/update-script.sh | 1 +
 5 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index 58a9d6c629ea..abec544881cb 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -1,4 +1,4 @@
-lib: { rke2Version, rke2RepoSha256, rke2VendorHash, updateScript
+lib: { releaseName, rke2Version, rke2RepoSha256, rke2VendorHash, updateScript
 
 , rke2Commit, k8sImageTag, etcdVersion, pauseVersion, ccmVersion, dockerizedVersion, ... }:
 
@@ -91,9 +91,9 @@ buildGoModule rec {
       package = rke2;
       version = "v${version}";
     };
-  } // lib.optionalAttrs stdenv.isLinux {
-    inherit (nixosTests) rke2;
-  };
+  } // (lib.optionalAttrs stdenv.isLinux (lib.mapAttrs (
+      name: value: nixosTests.rke2.${name}.${releaseName}
+    ) nixosTests.rke2));
 
   meta = with lib; {
     homepage = "https://github.com/rancher/rke2";
diff --git a/pkgs/applications/networking/cluster/rke2/latest/versions.nix b/pkgs/applications/networking/cluster/rke2/latest/versions.nix
index c1b2695fd9d7..85620750cbe2 100644
--- a/pkgs/applications/networking/cluster/rke2/latest/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/latest/versions.nix
@@ -1,4 +1,5 @@
 {
+  releaseName = "rke2_latest";
   rke2Version = "1.30.1+rke2r1";
   rke2RepoSha256 = "0jrvvpj9fnlbykyr06w1f92ay708xzaizg8dhg1z4bsq1cdgs33k";
   rke2Commit = "e7f87c6dd56fdd76a7dab58900aeea8946b2c008";
diff --git a/pkgs/applications/networking/cluster/rke2/stable/versions.nix b/pkgs/applications/networking/cluster/rke2/stable/versions.nix
index 0fd4279226fe..7a7b6f6061d7 100644
--- a/pkgs/applications/networking/cluster/rke2/stable/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/stable/versions.nix
@@ -1,4 +1,5 @@
 {
+  releaseName = "rke2_stable";
   rke2Version = "1.28.10+rke2r1";
   rke2RepoSha256 = "1pbanikvrl6rqrplrpvjc9ym8qq1yrs621gwy99shp0prfw5zvsx";
   rke2Commit = "b0d0d687d98f4fa015e7b30aaf2807b50edcc5d7";
diff --git a/pkgs/applications/networking/cluster/rke2/testing/versions.nix b/pkgs/applications/networking/cluster/rke2/testing/versions.nix
index c0447324a112..97a9fe5143f9 100644
--- a/pkgs/applications/networking/cluster/rke2/testing/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/testing/versions.nix
@@ -1,4 +1,5 @@
 {
+  releaseName = "rke2_testing";
   rke2Version = "1.30.1-rc3+rke2r1";
   rke2RepoSha256 = "0jrvvpj9fnlbykyr06w1f92ay708xzaizg8dhg1z4bsq1cdgs33k";
   rke2Commit = "e7f87c6dd56fdd76a7dab58900aeea8946b2c008";
diff --git a/pkgs/applications/networking/cluster/rke2/update-script.sh b/pkgs/applications/networking/cluster/rke2/update-script.sh
index 608f49bb6490..f3a6a3242790 100755
--- a/pkgs/applications/networking/cluster/rke2/update-script.sh
+++ b/pkgs/applications/networking/cluster/rke2/update-script.sh
@@ -39,6 +39,7 @@ FAKE_HASH="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
 
 cat > ./${CHANNEL_NAME}/versions.nix << EOF
 {
+  releaseName = "rke2_${CHANNEL_NAME}";
   rke2Version = "${RKE2_VERSION}";
   rke2RepoSha256 = "${RKE2_REPO_SHA256}";
   rke2Commit = "${RKE2_COMMIT}";
