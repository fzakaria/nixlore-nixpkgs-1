From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapi-tui: 0.5.0 -> 0.6.1
Date: Sat, 23 Mar 2024 09:33:14 +0000
Message-ID: <298320.patch.43ff26d2c80e@nixpkgs.nixlore.dev>
In-Reply-To: <298320@nixpkgs.nixlore.dev>
References: <298320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298320/commits/43ff26d2c80e9b8ddba85a51f97d17b868cc69cc
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/op/openapi-tui/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openapi-tui/package.nix b/pkgs/by-name/op/openapi-tui/package.nix
index fdbc0b6cb1d3..dccd2f891f0c 100644
--- a/pkgs/by-name/op/openapi-tui/package.nix
+++ b/pkgs/by-name/op/openapi-tui/package.nix
@@ -2,20 +2,31 @@
 , rustPlatform
 , fetchFromGitHub
 , pkg-config
+, perl
+, openssl
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "openapi-tui";
-  version = "0.5.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "zaghaghi";
     repo = "openapi-tui";
     rev = version;
-    hash = "sha256-flxQ5+nLacQAkrxJafw9D3iXYTFpHcmTshEySmFJ0Cc=";
+    hash = "sha256-xs+XsXED74UP+Z/0KnXtqjNZbiqPESQDciDCx2KSVac=";
   };
 
-  cargoHash = "sha256-vfEDbUrIXc498QnMJJlMGyTUDvlHgquB5GpWTe7yCvM=";
+  nativeBuildInputs = [
+    pkg-config
+    perl
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  cargoHash = "sha256-rL31GzYdRAijaa7V3xaotxAKpF7FqkKTp0KHAK41rmQ=";
 
   meta = with lib; {
     description = "Terminal UI to list, browse and run APIs defined with openapi spec";
