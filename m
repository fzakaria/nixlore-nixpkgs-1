From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/59] rPackages.scDDboost: fix build
Date: Fri, 28 Feb 2025 22:53:05 +0000
Message-ID: <385925.patch.d4dc93d483d2@nixpkgs.nixlore.dev>
In-Reply-To: <385925@nixpkgs.nixlore.dev>
References: <385925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385925/commits/d4dc93d483d25fea363d90b224c3c50538f8e151
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 890112c4d635..4d5b3d7c4714 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1139,6 +1139,18 @@ let
       ];
     });
 
+    scDDboost = old.scDDboost.overrideAttrs (attrs: {
+      postPatch = ''
+        # https://code.bioconductor.org/browse/scDDboost/commit/f704a727c906075a2e271e9e2db93cf31e3822f5
+        substituteInPlace "DESCRIPTION" \
+          --replace-fail "c++11" "c++14"
+        # https://code.bioconductor.org/browse/scDDboost/commit/74d46e266957b38fe77185fa3ce683f891706538
+        substituteInPlace "src/Makevars" \
+          --replace-fail "#CXX_STD = CXX11" "CXX_STD = CXX14"
+      '';
+    });
+
+
     sf = old.sf.overrideAttrs (attrs: {
       configureFlags = [
         "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
