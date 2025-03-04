From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.awdb: fixed build
Date: Tue, 04 Mar 2025 09:21:11 +0000
Message-ID: <386960.patch.d45ec8249408@nixpkgs.nixlore.dev>
In-Reply-To: <386960@nixpkgs.nixlore.dev>
References: <386960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386960/commits/d45ec8249408f09f8114e6afcba5ed6e1b594792
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 615ddf5e866c..92aba6a89c07 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -514,6 +514,7 @@ let
     arcgisutils = with pkgs; [ cargo rustc ];
     arcgisgeocode = with pkgs; [ cargo rustc ];
     arcgisplaces = with pkgs; [ pkg-config openssl.dev cargo rustc ];
+    awdb = [ pkgs.cargo ];
     apcf = with pkgs; [ geos ];
     SemiCompRisks = [ pkgs.gsl ];
     showtext = with pkgs; [ zlib libpng icu freetype.dev ];
@@ -1109,6 +1110,12 @@ let
       ];
     });
 
+    awdb = old.awdb.overrideAttrs (attrs: {
+      postPatch = ''
+        patchShebangs configure
+      '';
+    });
+
     clarabel = old.clarabel.overrideAttrs (attrs: {
       postPatch = ''
         patchShebangs configure
