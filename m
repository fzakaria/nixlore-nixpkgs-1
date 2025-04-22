From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] rPackages.cn_farms: fix build
Date: Tue, 22 Apr 2025 20:22:57 +0000
Message-ID: <400924.patch.fdca3f8e35d2@nixpkgs.nixlore.dev>
In-Reply-To: <400924@nixpkgs.nixlore.dev>
References: <400924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400924/commits/fdca3f8e35d2e475aba9876fd808544fcb8fa9f8
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e8767debb668..383e917c8fa7 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1787,6 +1787,15 @@ let
       '';
     });
 
+    cn_farms = old.cn_farms.overrideAttrs (attrs: {
+      postPatch = ''
+        # https://developer.r-project.org/blosxom.cgi/R-devel/NEWS/2025/01/08#n2025-01-08
+        substituteInPlace "src/sparse_farms.c" \
+        --replace-fail "Calloc" "R_Calloc" \
+        --replace-fail "Free" "R_Free"
+      '';
+    });
+
     PICS = old.PICS.overrideAttrs (attrs: {
       postPatch = ''
         # https://developer.r-project.org/blosxom.cgi/R-devel/NEWS/2025/01/08#n2025-01-08
