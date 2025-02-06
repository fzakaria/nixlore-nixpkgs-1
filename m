From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] rke2_1_31: init at 1.31.5+rke2r1
Date: Thu, 06 Feb 2025 14:01:10 +0000
Message-ID: <379844.patch.8c2720a94135@nixpkgs.nixlore.dev>
In-Reply-To: <379844@nixpkgs.nixlore.dev>
References: <379844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379844/commits/8c2720a94135313c6108de69900b8cfaf8904a8e
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.31.5%2Brke2r1

Additionally, rke2_stable now is an alias to rke_1_31 as both are the
same package.
---
 .../networking/cluster/rke2/1_31/versions.nix      | 11 +++++++++++
 .../networking/cluster/rke2/default.nix            | 10 ++++++----
 .../networking/cluster/rke2/stable/versions.nix    | 14 --------------
 pkgs/top-level/all-packages.nix                    |  1 +
 4 files changed, 18 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/applications/networking/cluster/rke2/1_31/versions.nix
 delete mode 100644 pkgs/applications/networking/cluster/rke2/stable/versions.nix

diff --git a/pkgs/applications/networking/cluster/rke2/1_31/versions.nix b/pkgs/applications/networking/cluster/rke2/1_31/versions.nix
new file mode 100644
index 000000000000..9fcc4fd66b7f
--- /dev/null
+++ b/pkgs/applications/networking/cluster/rke2/1_31/versions.nix
@@ -0,0 +1,11 @@
+{
+  rke2Version = "1.31.5+rke2r1";
+  rke2Commit = "08e198bbe3f0b8d4c9b0af4d92085c06bb94aa89";
+  rke2TarballHash = "sha256-GG1GOs/kLWDCvc/+l0ymRpJzEthIyGpampCjvfnEPB8=";
+  rke2VendorHash = "sha256-xWqMidOWiLgJXp6AEITkyOieLw4yi1JMmi80YS4RNy0=";
+  k8sImageTag = "v1.31.5-rke2r1-build20250115";
+  etcdVersion = "v3.5.16-k3s1-build20241106";
+  pauseVersion = "3.6";
+  ccmVersion = "v1.31.2-0.20241016053446-0955fa330f90-build20241016";
+  dockerizedVersion = "v1.31.5-rke2r1";
+}
diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index addbe86ef0fc..509c8764813b 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -4,7 +4,7 @@ let
   common = opts: callPackage (import ./builder.nix lib opts);
   extraArgs = builtins.removeAttrs args [ "callPackage" ];
 in
-{
+rec {
   rke2_1_29 = common (
     (import ./1_29/versions.nix)
     // {
@@ -25,12 +25,12 @@ in
     }
   ) extraArgs;
 
-  rke2_stable = common (
-    (import ./stable/versions.nix)
+  rke2_1_31 = common (
+    (import ./1_31/versions.nix)
     // {
       updateScript = [
         ./update-script.sh
-        "stable"
+        "31"
       ];
     }
   ) extraArgs;
@@ -44,4 +44,6 @@ in
       ];
     }
   ) extraArgs;
+
+  rke2_stable = rke2_1_31;
 }
diff --git a/pkgs/applications/networking/cluster/rke2/stable/versions.nix b/pkgs/applications/networking/cluster/rke2/stable/versions.nix
deleted file mode 100644
index 4b9e4e8ace44..000000000000
--- a/pkgs/applications/networking/cluster/rke2/stable/versions.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{
-  rke2Version = "1.31.5+rke2r1";
-  rke2Commit = "08e198bbe3f0b8d4c9b0af4d92085c06bb94aa89";
-  rke2TarballHash = "sha256-GG1GOs/kLWDCvc/+l0ymRpJzEthIyGpampCjvfnEPB8=";
-  rke2VendorHash = "sha256-xWqMidOWiLgJXp6AEITkyOieLw4yi1JMmi80YS4RNy0=";
-  k8sVersion = "v1.31.5";
-  k8sImageTag = "v1.31.5-rke2r1-build20250115";
-  etcdVersion = "v3.5.16-k3s1-build20241106";
-  pauseVersion = "3.6";
-  ccmVersion = "v1.31.2-0.20241016053446-0955fa330f90-build20241016";
-  dockerizedVersion = "v1.31.5-rke2r1";
-  golangVersion = "go1.22.10";
-  eol = "2025-10-28";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d109f769c65..3508ef789e67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14999,6 +14999,7 @@ with pkgs;
   inherit (callPackage ../applications/networking/cluster/rke2 { })
     rke2_1_29
     rke2_1_30
+    rke2_1_31
     rke2_stable
     rke2_latest
     ;
