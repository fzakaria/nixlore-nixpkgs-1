From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.rmsb: fix configure error
Date: Sat, 02 Mar 2024 23:35:20 +0000
Message-ID: <292916.patch.6d5b09140da1@nixpkgs.nixlore.dev>
In-Reply-To: <292916@nixpkgs.nixlore.dev>
References: <292916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292916/commits/6d5b09140da1c14e629e4c74fc9ae6ea82a70993
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index efbd6b88a2a3..1f10b44f8b85 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1073,6 +1073,15 @@ let
       '';
     });
 
+    rmsb = let
+        R-with-rstantools = pkgs.rWrapper.override{packages = with pkgs.rPackages; [ rstantools ];};
+      in old.rmsb.overrideAttrs (attrs: {
+        postPatch = ''
+          substituteInPlace "./configure" \
+            --replace-fail \$\{R_HOME\} "${R-with-rstantools}"
+        '';
+      });
+
     s2 = old.s2.overrideAttrs (attrs: {
       PKGCONFIG_CFLAGS = "-I${pkgs.openssl.dev}/include";
       PKGCONFIG_LIBS = "-Wl,-rpath,${lib.getLib pkgs.openssl}/lib -L${lib.getLib pkgs.openssl}/lib -lssl -lcrypto";
