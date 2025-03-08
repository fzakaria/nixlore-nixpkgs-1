From: "Brandt Keller" <brandt.keller@defenseunicorns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] feat(zarf): re-add postInstall
Date: Sat, 08 Mar 2025 19:06:08 +0000
Message-ID: <388272.patch.7fa0e07b024f@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272/commits/7fa0e07b024ff3fe2baaf8281c79ea0d402d2a2b
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Brandt Keller <brandt.keller@defenseunicorns.com>
---
 pkgs/by-name/za/zarf/package.nix | 82 ++++++--------------------------
 1 file changed, 14 insertions(+), 68 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index a9499ffbad71..0b9ffe41f10d 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -1,65 +1,3 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  stdenv,
-}:
-
-buildGoModule rec {
-  pname = "zarf";
-  version = "0.41.0";
-
-  src = fetchFromGitHub {
-    owner = "defenseunicorns";
-    repo = "zarf";
-    rev = "v${version}";
-    hash = "sha256-rY9xWqJ+2Yfs6VRHTF89LmuEruAavDI7MgBm4UFEuBs=";
-  };
-
-  vendorHash = "sha256-Cz+w0tOEamCxf61hvQ03X/kXPY+qrmdBN8s26lr/wZ8=";
-  proxyVendor = true;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  preBuild = ''
-    mkdir -p build/ui
-    touch build/ui/index.html
-  '';
-
-  doCheck = false;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X"
-    "github.com/defenseunicorns/zarf/src/config.CLIVersion=${src.rev}"
-    "-X"
-    "k8s.io/component-base/version.gitVersion=v0.0.0+zarf${src.rev}"
-    "-X"
-    "k8s.io/component-base/version.gitCommit=${src.rev}"
-    "-X"
-    "k8s.io/component-base/version.buildDate=1970-01-01T00:00:00Z"
-  ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    export K9S_LOGS_DIR=$(mktemp -d)
-    installShellCompletion --cmd zarf \
-      --bash <($out/bin/zarf completion --no-log-file bash) \
-      --fish <($out/bin/zarf completion --no-log-file fish) \
-      --zsh  <($out/bin/zarf completion --no-log-file zsh)
-  '';
-
-  meta = with lib; {
-    description = "DevSecOps for Air Gap & Limited-Connection Systems. https://zarf.dev";
-    mainProgram = "zarf";
-    homepage = "https://github.com/defenseunicorns/zarf.git";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ ragingpastry ];
-  };
-}
-
-
 { lib, stdenv, fetchurl }:
 
 let
@@ -75,10 +13,10 @@ let
 
   # Define architecture-specific hashes (update these with correct hashes)
   hashes = {
-    "x86_64-linux" = "sha256-UPDATE_THIS_HASH_AMD64";
-    "aarch64-linux" = "sha256-UPDATE_THIS_HASH_ARM64";
-    "x86_64-darwin" = "sha256-UPDATE_THIS_HASH_MAC_AMD64";
-    "aarch64-darwin" = "sha256-UPDATE_THIS_HASH_MAC_ARM64";
+    "x86_64-linux" = "sha256-8e77c8194a73fc82496f745f6517ef80f472560a574769eea8460d7d809c42eb";
+    "aarch64-linux" = "sha256-3b6d45becb7c507a699c402744a84c578297b303716aff8e3078a3c479282722";
+    "x86_64-darwin" = "sha256-94cbb26d0b2030ce416354f225e7dd04c6aa227a350b955af57b515de02c5709";
+    "aarch64-darwin" = "sha256-203f6a0061331a30625308cad60f2f58eaaea4e1f8fd968463d1a1f876f94120";
   };
 
   # Select the correct binary URL and hash for the current system
@@ -92,18 +30,26 @@ in stdenv.mkDerivation {
   pname = "zarf";
   inherit version src;
 
-  nativeBuildInputs = [];
+  nativeBuildInputs = [ installShellFiles ];
 
   installPhase = ''
     mkdir -p $out/bin
     install -m755 $src $out/bin/zarf
   '';
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    export K9S_LOGS_DIR=$(mktemp -d)
+    installShellCompletion --cmd zarf \
+      --bash <($out/bin/zarf completion --no-log-file bash) \
+      --fish <($out/bin/zarf completion --no-log-file fish) \
+      --zsh  <($out/bin/zarf completion --no-log-file zsh)
+  '';
+
   meta = with lib; {
     description = "DevSecOps for Air Gap & Limited-Connection Systems. https://zarf.dev";
     homepage = "https://github.com/zarf-dev/zarf";
     license = licenses.asl20;
     maintainers = with maintainers; [ ragingpastry ];
-    platforms = builtins.attrNames urls; # Automatically set supported platforms
+    platforms = builtins.attrNames urls;
   };
 }
