From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.luv: use system libuv
Date: Tue, 13 Feb 2024 11:23:58 +0000
Message-ID: <288512.patch.d5e9cd442aac@nixpkgs.nixlore.dev>
In-Reply-To: <288512@nixpkgs.nixlore.dev>
References: <288512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288512/commits/d5e9cd442aac7ecb05de1423d27177c22535e88d
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/luv/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
index 5fcc152f72b0..152a44347f33 100644
--- a/pkgs/development/ocaml-modules/luv/default.nix
+++ b/pkgs/development/ocaml-modules/luv/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildDunePackage, ocaml, fetchurl
+{ lib, buildDunePackage, ocaml, fetchurl, libuv
 , ctypes, result
 , alcotest
 , file
@@ -21,7 +21,10 @@ buildDunePackage rec {
     done
   '';
 
+  env.LUV_USE_SYSTEM_LIBUV = "yes";
+
   nativeBuildInputs = [ file ];
+  buildInputs = [ libuv ];
   propagatedBuildInputs = [ ctypes result ];
   checkInputs = [ alcotest ];
   # Alcotest depends on fmt that needs 4.08 or newer
