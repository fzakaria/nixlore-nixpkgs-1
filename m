From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcftools: fix build for gcc 14
Date: Sat, 08 Mar 2025 13:42:28 +0000
Message-ID: <388213.patch.3ae8045c18e9@nixpkgs.nixlore.dev>
In-Reply-To: <388213@nixpkgs.nixlore.dev>
References: <388213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388213/commits/3ae8045c18e975388a534a7b724f93acf8017ead
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcftools/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xc/xcftools/package.nix b/pkgs/by-name/xc/xcftools/package.nix
index aa4cf0519aa0..2a5d14f42a8f 100644
--- a/pkgs/by-name/xc/xcftools/package.nix
+++ b/pkgs/by-name/xc/xcftools/package.nix
@@ -39,6 +39,9 @@ stdenv.mkDerivation rec {
 
     # xcfview needs mailcap and isn't that useful anyway
     sed -i -e '/BINARIES/s/xcfview//' Makefile.in
+
+    # add missing header
+    sed -e '1i#include <stdlib.h>' -i xcf-general.c
   '';
 
   meta = {
