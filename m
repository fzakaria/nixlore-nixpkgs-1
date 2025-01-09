From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] satysfi: modernized derivation - Removed rec - Removed with lib; - Formatted via nixfmt-rfc-style
Date: Thu, 09 Jan 2025 08:44:20 +0000
Message-ID: <372315.patch.9e6e534c368a@nixpkgs.nixlore.dev>
In-Reply-To: <372315@nixpkgs.nixlore.dev>
References: <372315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372315/commits/9e6e534c368abe1a374291700e73c68a2ffdf1f1
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satysfi/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sa/satysfi/package.nix b/pkgs/by-name/sa/satysfi/package.nix
index b9a67133a986..4b3afcf4a3a5 100644
--- a/pkgs/by-name/sa/satysfi/package.nix
+++ b/pkgs/by-name/sa/satysfi/package.nix
@@ -30,10 +30,12 @@ let
     inherit (ocamlPackages.yojson) meta;
   };
   ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+  version = "0.0.11";
 in
-ocamlPackages.buildDunePackage rec {
+ocamlPackages.buildDunePackage {
   pname = "satysfi";
-  version = "0.0.11";
+  inherit version;
+
   src = fetchFromGitHub {
     owner = "gfngfn";
     repo = "SATySFi";
@@ -83,13 +85,13 @@ ocamlPackages.buildDunePackage rec {
       $out/share/satysfi/dist/fonts/Junicode.ttf
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/gfngfn/SATySFi";
     description = "Statically-typed, functional typesetting system";
     changelog = "https://github.com/gfngfn/SATySFi/blob/v${version}/CHANGELOG.md";
-    license = licenses.lgpl3Only;
-    maintainers = [ maintainers.mt-caret ];
-    platforms = platforms.all;
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ mt-caret ];
+    platforms = lib.platforms.all;
     mainProgram = "satysfi";
   };
 }
