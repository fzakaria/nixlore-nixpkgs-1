From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/59] rPackages.redatamx: fixed build
Date: Fri, 28 Feb 2025 22:52:30 +0000
Message-ID: <385925.patch.a13d4a81b4f1@nixpkgs.nixlore.dev>
In-Reply-To: <385925@nixpkgs.nixlore.dev>
References: <385925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385925/commits/a13d4a81b4f1f4d11e48c2b88eb4d6beab51a387
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 615ddf5e866c..8debb7605d44 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1592,6 +1592,18 @@ let
       enableParallelBuilding = false;
     });
 
+    redatamx = old.redatamx.overrideAttrs (attrs: {
+      preConfigure = let
+        redatam-core = pkgs.fetchzip {
+          url = "https://redatam-core.s3.us-west-2.amazonaws.com/core-dev/linux/redatamx-core-linux-20241222.zip";
+          hash = "sha256-CagDpv7v5fj/NgaC5fmYc5UuKuBVlT3gauH2ItVnIIY=";
+        };
+      in ''
+        mkdir -p ./inst/redengine/
+        cp ${redatam-core}/lib/libredengine-1.0.0-rc2.so ./inst/redengine/libredengine-1.0.0-rc2.so
+      '';
+    });
+
     immunotation = let
       MHC41alleleList = fetchurl {
         url = "https://services.healthtech.dtu.dk/services/NetMHCpan-4.1/allele.list";
