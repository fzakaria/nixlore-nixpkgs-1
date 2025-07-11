From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.logs: 0.8.0 -> 0.9.0
Date: Fri, 11 Jul 2025 03:35:40 +0000
Message-ID: <424216.patch.f9a7665ebb2f@nixpkgs.nixlore.dev>
In-Reply-To: <424216@nixpkgs.nixlore.dev>
References: <424216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424216/commits/f9a7665ebb2ff53b7b2495bd0c1bbae76c9e054a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/logs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
index 2befcaa51dcc..83bac5d7776c 100644
--- a/pkgs/development/ocaml-modules/logs/default.nix
+++ b/pkgs/development/ocaml-modules/logs/default.nix
@@ -10,7 +10,7 @@
   lwt,
   cmdliner,
   fmt,
-  fmtSupport ? lib.versionAtLeast ocaml.version "4.08",
+  fmtSupport ? true,
   js_of_ocaml-compiler,
   jsooSupport ? true,
   lwtSupport ? true,
@@ -49,17 +49,17 @@ let
   optional_buildInputs = map (d: d.pkg) (lib.filter (d: d.enabled) optional_deps);
 in
 
-if lib.versionOlder ocaml.version "4.03" then
+if lib.versionOlder ocaml.version "4.14" then
   throw "logs is not available for OCaml ${ocaml.version}"
 else
 
   stdenv.mkDerivation rec {
     name = "ocaml${ocaml.version}-${pname}-${version}";
-    version = "0.8.0";
+    version = "0.9.0";
 
     src = fetchurl {
       url = "${webpage}/releases/${pname}-${version}.tbz";
-      hash = "sha256-mmFRQJX6QvMBIzJiO2yNYF1Ce+qQS2oNF3+OwziCNtg=";
+      hash = "sha256-7pcGW6Qc4o8Z3qlFPGvsTg7yYWWtc5TEEx6gxlwPBtU=";
     };
 
     nativeBuildInputs = [
