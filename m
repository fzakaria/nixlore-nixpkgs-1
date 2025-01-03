From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flrig: fix cross / strictDeps build
Date: Fri, 03 Jan 2025 08:24:24 +0000
Message-ID: <370534.patch.4e67cff74c39@nixpkgs.nixlore.dev>
In-Reply-To: <370534@nixpkgs.nixlore.dev>
References: <370534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370534/commits/4e67cff74c392503a12fa03ef411f2094d0bea00
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flrig/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/flrig/package.nix b/pkgs/by-name/fl/flrig/package.nix
index 7e7b9f023667..083ff5bc48b5 100644
--- a/pkgs/by-name/fl/flrig/package.nix
+++ b/pkgs/by-name/fl/flrig/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  env.FLTK_CONFIG = lib.getExe' (lib.getDev fltk13) "fltk-config";
+
   meta = {
     description = "Digital modem rig control program";
     homepage = "https://sourceforge.net/projects/fldigi/";
