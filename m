From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chmlib: Also build binary utilities and developper libraries
Date: Tue, 04 Mar 2025 09:51:07 +0000
Message-ID: <386969.patch.05841708916e@nixpkgs.nixlore.dev>
In-Reply-To: <386969@nixpkgs.nixlore.dev>
References: <386969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386969/commits/05841708916eb3d91b5fb07e800228812c1f9488
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 pkgs/by-name/ch/chmlib/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ch/chmlib/package.nix b/pkgs/by-name/ch/chmlib/package.nix
index 6c3ce72e3576..6b7f22c09c8f 100644
--- a/pkgs/by-name/ch/chmlib/package.nix
+++ b/pkgs/by-name/ch/chmlib/package.nix
@@ -22,6 +22,11 @@ stdenv.mkDerivation rec {
     NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
   };
 
+  configureFlags = [
+    "--enable-examples"
+    "--enable-devel"
+  ];
+
   meta = with lib; {
     homepage = "http://www.jedrea.com/chmlib";
     license = licenses.lgpl2;
