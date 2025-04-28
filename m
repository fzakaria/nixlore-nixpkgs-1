From: "Edwin Hermans" <edwin@madtech.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] devbox: 0.14.0 -> 0.14.2
Date: Mon, 28 Apr 2025 20:14:29 +0000
Message-ID: <402615.patch.e91a2e4beb4a@nixpkgs.nixlore.dev>
In-Reply-To: <402615@nixpkgs.nixlore.dev>
References: <402615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402615/commits/e91a2e4beb4ad896286cbbdbee62e8537db89b3d
X-GitHub-Login: madeddie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update references for jetpack.io to jetify.com

Project switched to 1.24 in jetify-com/devbox#2533
---
 pkgs/development/tools/devbox/default.nix | 12 ++++++------
 pkgs/top-level/all-packages.nix           |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/devbox/default.nix b/pkgs/development/tools/devbox/default.nix
index 2f57f15fd49a..9a0a690af2fd 100644
--- a/pkgs/development/tools/devbox/default.nix
+++ b/pkgs/development/tools/devbox/default.nix
@@ -7,19 +7,19 @@
 }:
 buildGoModule rec {
   pname = "devbox";
-  version = "0.14.0";
+  version = "0.14.2";
 
   src = fetchFromGitHub {
-    owner = "jetpack-io";
+    owner = "jetify-com";
     repo = pname;
     rev = version;
-    hash = "sha256-ka3knS57Nc9LvGxr2DitcfI7VlkqsVXIi/llFFMb14g=";
+    hash = "sha256-bnquJceB1zaW1ZWU5yOWP35fkpgZWW8QQA6wzsq+RKc=";
   };
 
   ldflags = [
     "-s"
     "-w"
-    "-X go.jetpack.io/devbox/internal/build.Version=${version}"
+    "-X go.jetify.com/devbox/internal/build.Version=${version}"
   ];
 
   subPackages = [ "cmd/devbox" ];
@@ -27,7 +27,7 @@ buildGoModule rec {
   # integration tests want file system access
   doCheck = false;
 
-  vendorHash = "sha256-og8FrWOC3Cq3KucXYcpiI1BHQS9kRPQkxyaDypFYdn0=";
+  vendorHash = "sha256-zqkuq8MlUCELjo4Z/uJhs65XUYyH755/ohgz1Ao4UAQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -40,7 +40,7 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "Instant, easy, predictable shells and containers";
-    homepage = "https://www.jetpack.io/devbox";
+    homepage = "https://www.jetify.com/devbox";
     license = licenses.asl20;
     maintainers = with maintainers; [
       urandom
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 428a72e02e45..2a26570aeed4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8176,7 +8176,7 @@ with pkgs;
 
   dbt = with python3Packages; toPythonApplication dbt-core;
 
-  devbox = callPackage ../development/tools/devbox { buildGoModule = buildGo123Module; };
+  devbox = callPackage ../development/tools/devbox { buildGoModule = buildGo124Module; };
 
   libcxx = llvmPackages.libcxx;
 
