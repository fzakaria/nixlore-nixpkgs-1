From: "Thomas Le Duc" <dev@tleduc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartcat: 1.7.1 -> 2.1.0
Date: Wed, 06 Nov 2024 13:06:14 +0000
Message-ID: <354016.patch.3e646301a07e@nixpkgs.nixlore.dev>
In-Reply-To: <354016@nixpkgs.nixlore.dev>
References: <354016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354016/commits/3e646301a07eb30da02f8c7775f6b3865c0ebac2
X-GitHub-Login: thled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartcat/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sm/smartcat/package.nix b/pkgs/by-name/sm/smartcat/package.nix
index e68ce1185777..c340d0a6cee4 100644
--- a/pkgs/by-name/sm/smartcat/package.nix
+++ b/pkgs/by-name/sm/smartcat/package.nix
@@ -3,7 +3,6 @@
 , rustPlatform
 
 , darwin
-, libX11
 , openssl
 , pkg-config
 , stdenv
@@ -11,16 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "smartcat";
-  version = "1.7.1";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "efugier";
     repo = "smartcat";
     rev = "refs/tags/${version}";
-    hash = "sha256-62yvXrhk9JO7JBfD7tNFjba2nHxdqAVyMIW3q+2Aomc=";
+    hash = "sha256-QoMBQ/Xjh/xbsE9HthUKwm5v2tiN1tC2u6I/aOeO6ws=";
   };
 
-  cargoHash = "sha256-y0EA6pDxAO4mxZE+k15LUrjxsDD4A/KxvJltZL9Lqgc=";
+  cargoHash = "sha256-SAv2tgo5jBSsVhLM2FR5S9Sg0yZBghSKKSV9hhUCvCk=";
 
   nativeBuildInputs = [
     pkg-config
@@ -28,7 +27,6 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     openssl
-    libX11
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.AppKit
