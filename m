From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/44] rPackages.EBSeq: backport fix
Date: Wed, 05 Mar 2025 21:37:39 +0000
Message-ID: <387412.patch.2debac024e8b@nixpkgs.nixlore.dev>
In-Reply-To: <387412@nixpkgs.nixlore.dev>
References: <387412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387412/commits/2debac024e8b934b3f101c69e4686428833e7f66
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 615ddf5e866c..bc6f9e5cfafc 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1179,6 +1179,17 @@ let
       postPatch = "patchShebangs configure";
     });
 
+    EBSeq = old.EBSeq.overrideAttrs (attrs: {
+      postPatch = ''
+        # https://code.bioconductor.org/browse/EBSeq/commit/d18c41cc3eb96ca82a7c55f0d60287e28785281e
+        substituteInPlace "DESCRIPTION" \
+          --replace-fail "c++11" "c++14"
+        # https://code.bioconductor.org/browse/EBSeq/commit/fd9ccf425b3c8c0f209de77e7d6e9a1d0c839d68
+        substituteInPlace "src/Makevars" \
+          --replace-fail "#CXX_STD = CXX11" "CXX_STD = CXX14"
+      '';
+    });
+
    gmailr = old.gmailr.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
