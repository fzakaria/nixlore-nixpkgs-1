From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-collector-contrib: fix darwin build
Date: Thu, 05 Dec 2024 18:30:03 +0000
Message-ID: <362159.patch.17ddfd8ca109@nixpkgs.nixlore.dev>
In-Reply-To: <362159@nixpkgs.nixlore.dev>
References: <362159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362159/commits/17ddfd8ca1090321149a6d857110fd8eee856569
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/opentelemetry-collector/releases.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/opentelemetry-collector/releases.nix b/pkgs/tools/misc/opentelemetry-collector/releases.nix
index 508fe54693ed..3f816f2ebd05 100644
--- a/pkgs/tools/misc/opentelemetry-collector/releases.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/releases.nix
@@ -81,6 +81,7 @@ let
       name,
       sourceHash,
       vendorHash,
+      proxyVendor ? false,
     }:
     let
       package = buildGoModule {
@@ -92,7 +93,7 @@ let
           hash = sourceHash;
         };
 
-        inherit vendorHash;
+        inherit proxyVendor vendorHash;
 
         nativeBuildInputs = [ installShellFiles ];
 
@@ -155,7 +156,8 @@ lib.recurseIntoAttrs {
   otelcol-contrib = mkDistribution {
     name = "otelcol-contrib";
     sourceHash = "sha256-1TIzfR9F6iwSwoDc08SdOWYH378Y3qjwOcQ4IDbHTWE=";
-    vendorHash = "sha256-KObLO3bXqGL1WSTKbJjg+hYJ9sYU4rn9gC/o38U1XJI=";
+    vendorHash = "sha256-AmSn2M+HkOpZ0ev6Gjb+gaeE+h70W/RtXKMqaModJPs=";
+    proxyVendor = true; # hash mismatch between linux and darwin
   };
 
   otelcol-k8s = mkDistribution {
