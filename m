From: "Matilda Horger" <matilda.horger@freshrealm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-bindata-assetfs: unstable-2022-04-12 -> unstable-2025-02-01
Date: Fri, 21 Feb 2025 16:30:49 +0000
Message-ID: <383987.patch.e9da203ca448@nixpkgs.nixlore.dev>
In-Reply-To: <383987@nixpkgs.nixlore.dev>
References: <383987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383987/commits/e9da203ca448b8f749deb2db3b90cdd2e03cdbea
X-GitHub-Login: maddiehorger-fr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/go/go-bindata-assetfs/package.nix | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/go-bindata-assetfs/package.nix b/pkgs/by-name/go/go-bindata-assetfs/package.nix
index 0d6e3eb7a6a6..d7550e6907af 100644
--- a/pkgs/by-name/go/go-bindata-assetfs/package.nix
+++ b/pkgs/by-name/go/go-bindata-assetfs/package.nix
@@ -2,17 +2,20 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+
+  go-bindata,
+  makeWrapper,
 }:
 
 buildGoModule rec {
   pname = "go-bindata-assetfs";
-  version = "unstable-2022-04-12";
+  version = "unstable-2025-02-01";
 
   src = fetchFromGitHub {
-    owner = "elazarl";
+    owner = "elezarl";
     repo = "go-bindata-assetfs";
-    rev = "de3be3ce9537d87338bf26ac211d02d4fa568bb8";
-    hash = "sha256-yQgIaTl06nmIu8BfmQzrvEnlPQ2GQ/2nnvTmYXCL1oI=";
+    rev = "d06c361cdac6293509ed6ecb3d8ef0d46066a0f7";
+    hash = "sha256-rLeQbcv6V0Uc8iBEGMMnqxXcDJ2e91K96ZeYEYG6UCI=";
   };
 
   vendorHash = null;
@@ -22,6 +25,15 @@ buildGoModule rec {
     "-w"
   ];
 
+  nativeBuildInputs = [
+    go-bindata
+    makeWrapper
+  ];
+  postInstall = ''
+    wrapProgram $out/bin/go-bindata-assetfs \
+      --prefix PATH : ${go-bindata}/bin
+  '';
+
   meta = with lib; {
     description = "Serve embedded files from jteeuwen/go-bindata";
     mainProgram = "go-bindata-assetfs";
