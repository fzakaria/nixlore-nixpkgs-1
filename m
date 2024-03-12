From: "Sven Mattsen" <sven@sven.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kubectl-klock: 0.5.1 -> 0.6.0
Date: Tue, 12 Mar 2024 19:12:46 +0000
Message-ID: <295395.patch.4ddfd7f1d067@nixpkgs.nixlore.dev>
In-Reply-To: <295395@nixpkgs.nixlore.dev>
References: <295395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295395/commits/4ddfd7f1d067737429fe96a905752ac1fea3fbe1
X-GitHub-Login: scm2342
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/applejag/kubectl-klock/compare/v0.5.1...v0.6.0

Changelog: https://github.com/applejag/kubectl-klock/releases/tag/v0.6.0
---
 .../networking/cluster/kubectl-klock/default.nix            | 6 +++---
 pkgs/top-level/all-packages.nix                             | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubectl-klock/default.nix b/pkgs/applications/networking/cluster/kubectl-klock/default.nix
index 044e12837c9d..274cd7f2f9b8 100644
--- a/pkgs/applications/networking/cluster/kubectl-klock/default.nix
+++ b/pkgs/applications/networking/cluster/kubectl-klock/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "kubectl-klock";
-  version = "0.5.1";
+  version = "0.6.0";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -10,10 +10,10 @@ buildGoModule rec {
     owner = "applejag";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-q7Wq1mTjOB7tT66+LWIwwqltQcQSHD/VHLO7nCTZTQ0=";
+    hash = "sha256-Q52YN7IWMvUTtDY5Q0jW5EAyEEB4ebxotgor/HNz/Tg=";
   };
 
-  vendorHash = "sha256-3CJ/tmFFkmq6wHxbqk8u+GxxbSrUpB/JD5s/S7hegB8=";
+  vendorHash = "sha256-WiKfridBIKhd/UI0byYaCtMZ7FHAE6NBMLuKJe5SKV4=";
 
   postInstall = ''
     makeWrapper $out/bin/kubectl-klock $out/bin/kubectl_complete-klock --add-flags __complete
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40a56c4c9e6c..9f27b66e2098 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32782,7 +32782,9 @@ with pkgs;
 
   kubectl-images = callPackage ../applications/networking/cluster/kubectl-images { };
 
-  kubectl-klock = callPackage ../applications/networking/cluster/kubectl-klock { };
+  kubectl-klock = callPackage ../applications/networking/cluster/kubectl-klock {
+    buildGoModule = buildGo122Module;
+  };
 
   kubectl-ktop = callPackage ../applications/networking/cluster/kubectl-ktop { };
 
