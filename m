From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc-gateway: 2.22.0 -> 2.24.0
Date: Sun, 03 Nov 2024 04:14:26 +0000
Message-ID: <353276.patch.491ab28d9b79@nixpkgs.nixlore.dev>
In-Reply-To: <353276@nixpkgs.nixlore.dev>
References: <353276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353276/commits/491ab28d9b794d968a203730f6f839d3de6612b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fix the version check test.
---
 pkgs/by-name/gr/grpc-gateway/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gr/grpc-gateway/package.nix b/pkgs/by-name/gr/grpc-gateway/package.nix
index b2c7effd8007..836782985fb5 100644
--- a/pkgs/by-name/gr/grpc-gateway/package.nix
+++ b/pkgs/by-name/gr/grpc-gateway/package.nix
@@ -2,33 +2,33 @@
 
 buildGoModule rec {
   pname = "grpc-gateway";
-  version = "2.22.0";
+  version = "2.24.0";
 
   src = fetchFromGitHub {
     owner = "grpc-ecosystem";
     repo = "grpc-gateway";
-    rev = "v${version}";
-    sha256 = "sha256-I1w3gfV06J8xG1xJ+XuMIGkV2/Ofszo7SCC+z4Xb6l4=";
+    tag = "v${version}";
+    sha256 = "sha256-lUEoqXJF1k4/il9bdDTinkUV5L869njZNYqObG/mHyA=";
   };
 
-  vendorHash = "sha256-S4hcD5/BSGxM2qdJHMxOkxsJ5+Ks6m4lKHSS9+yZ17c=";
+  vendorHash = "sha256-Ttt7bPKU+TMKRg5550BS6fsPwYp0QJqcZ7NLrhttSdw=";
 
   ldflags = [
     "-X=main.version=${version}"
     "-X=main.date=1970-01-01T00:00:00Z"
-    "-X=main.commit=unknown"
+    "-X=main.commit=${version}"
   ];
 
   passthru.tests = {
     version = testers.testVersion {
       package = grpc-gateway;
       command = "protoc-gen-grpc-gateway --version";
-      version = "Version ${version}, commit unknown, built at 1970-01-01T00:00:00Z";
+      version = "Version ${version}, commit ${version}, built at 1970-01-01T00:00:00Z";
     };
     openapiv2Version = testers.testVersion {
       package = grpc-gateway;
       command = "protoc-gen-openapiv2 --version";
-      version = "Version ${version}, commit unknown, built at 1970-01-01T00:00:00Z";
+      version = "Version ${version}, commit ${version}, built at 1970-01-01T00:00:00Z";
     };
   };
 
