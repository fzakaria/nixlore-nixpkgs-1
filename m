From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] scite: fixup build with gcc13
Date: Tue, 12 Dec 2023 15:43:20 +0000
Message-ID: <273777.patch.98639164fb2e@nixpkgs.nixlore.dev>
In-Reply-To: <273777@nixpkgs.nixlore.dev>
References: <273777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273777/commits/98639164fb2e36f4cd9e85a0e2d198a23cf182f4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/scite/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/scite/default.nix b/pkgs/applications/editors/scite/default.nix
index 67ebd13134b2..9c230a2984eb 100644
--- a/pkgs/applications/editors/scite/default.nix
+++ b/pkgs/applications/editors/scite/default.nix
@@ -13,6 +13,12 @@ stdenv.mkDerivation {
   buildInputs = [ gtk2 ];
   sourceRoot = "scintilla/gtk";
 
+  CXXFLAGS = [
+    # GCC 13: error: 'intptr_t' does not name a type
+    "-include cstdint"
+    "-include system_error"
+  ];
+
   buildPhase = ''
     make
     cd ../../lexilla/src
