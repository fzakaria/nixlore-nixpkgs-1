From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.yojson: modernized derivation - Removed with lib; - Added meta.longDescription and meta.changelog
Date: Sat, 14 Jun 2025 01:10:16 +0000
Message-ID: <416568.patch.0fddcb8f9039@nixpkgs.nixlore.dev>
In-Reply-To: <416568@nixpkgs.nixlore.dev>
References: <416568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416568/commits/0fddcb8f9039d61d45bfed5b29d3ec49b8db9d63
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/yojson/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/yojson/default.nix b/pkgs/development/ocaml-modules/yojson/default.nix
index 8ecf8d7e099d..38003733dfca 100644
--- a/pkgs/development/ocaml-modules/yojson/default.nix
+++ b/pkgs/development/ocaml-modules/yojson/default.nix
@@ -16,11 +16,18 @@ buildDunePackage rec {
 
   propagatedBuildInputs = [ seq ];
 
-  meta = with lib; {
+  meta = {
     description = "Optimized parsing and printing library for the JSON format";
+    longDescription = ''
+      Yojson is an optimized parsing and printing library for the JSON format.
+
+      ydump is a pretty-printing command-line program provided with the
+      yojson package.
+    '';
+    changelog = "https://raw.githubusercontent.com/ocaml-community/${pname}/refs/tags/${version}/CHANGES.md";
     homepage = "https://github.com/ocaml-community/${pname}";
-    license = licenses.bsd3;
-    maintainers = [ maintainers.vbgl ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ vbgl ];
     mainProgram = "ydump";
   };
 }
