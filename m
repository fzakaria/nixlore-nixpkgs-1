From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] avalanchego: 1.11.11 -> 1.12.0-initial-poc.6
Date: Sat, 26 Oct 2024 13:35:23 +0000
Message-ID: <351441.patch.0720e51827fa@nixpkgs.nixlore.dev>
In-Reply-To: <351441@nixpkgs.nixlore.dev>
References: <351441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351441/commits/0720e51827fa00b6fe96a09a375b857cd33bfcbc
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avalanchego/package.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/av/avalanchego/package.nix b/pkgs/by-name/av/avalanchego/package.nix
index 8b37a1f1b6b9..c80180fc5621 100644
--- a/pkgs/by-name/av/avalanchego/package.nix
+++ b/pkgs/by-name/av/avalanchego/package.nix
@@ -1,27 +1,27 @@
 {
-  IOKit,
   buildGoModule,
   fetchFromGitHub,
   lib,
+  nix-update-script,
   stdenv,
 }:
 
 buildGoModule rec {
   pname = "avalanchego";
-  version = "1.11.11";
+  version = "1.12.0-initial-poc.6";
 
   src = fetchFromGitHub {
     owner = "ava-labs";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-9NhwxB5AeGvQgZbjNu5WWHiP194ws7s1WDtCntLr//g=";
+    repo = "avalanchego";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-LBwmoegsBWC2xlTc3BJDxyYX58b+X7g5xl9vnThVHW0=";
   };
 
-  vendorHash = "sha256-A8Bf/KzTFvC/hFLU1k6M89649wjoqnIXRQ1uJaTj9YA=";
-  # go mod vendor has a bug, see: https://github.com/golang/go/issues/57529
+  # https://github.com/golang/go/issues/57529
   proxyVendor = true;
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ IOKit ];
+  vendorHash = "sha256-slu0f0Y33aGuVpN5pZcRp9RJAXcLnZyUNO7pFdm+HrY=";
+
 
   subPackages = [ "main" ];
 
@@ -35,12 +35,14 @@ buildGoModule rec {
     mv $out/bin/{main,${pname}}
   '';
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Go implementation of an Avalanche node";
     homepage = "https://github.com/ava-labs/avalanchego";
     changelog = "https://github.com/ava-labs/avalanchego/releases/tag/v${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
       urandom
       qjoly
     ];
