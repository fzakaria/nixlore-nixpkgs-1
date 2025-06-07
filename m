From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] ocamlPackages.awa: 0.5.1 -> 0.5.2 Diff: https://github.com/mirage/awa-ssh/compare/v0.5.1...v0.5.2 Changelog: https://github.com/mirage/awa-ssh/releases/tag/v0.5.2
Date: Sat, 07 Jun 2025 04:31:26 +0000
Message-ID: <414639.patch.7d700131d48c@nixpkgs.nixlore.dev>
In-Reply-To: <414639@nixpkgs.nixlore.dev>
References: <414639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414639/commits/7d700131d48cd55b528f1e134e6db57780efb185
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/awa/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/awa/default.nix b/pkgs/development/ocaml-modules/awa/default.nix
index 5f563725ed9b..7ef7f917d77b 100644
--- a/pkgs/development/ocaml-modules/awa/default.nix
+++ b/pkgs/development/ocaml-modules/awa/default.nix
@@ -16,17 +16,18 @@
   cmdliner,
   base64,
   zarith,
+  mirage-mtime,
 }:
 
 buildDunePackage rec {
   pname = "awa";
-  version = "0.5.1";
+  version = "0.5.2";
 
   minimalOCamlVersion = "4.10";
 
   src = fetchurl {
     url = "https://github.com/mirage/awa-ssh/releases/download/v${version}/awa-${version}.tbz";
-    hash = "sha256-bd6vBgUwJh1MUlrgbdbBVTZMd3gcJGIX8EEJ5872n14=";
+    hash = "sha256-64gloekVN0YsBwUodrJc6QaNU3PGKMIZMPJWvBfzaj0=";
   };
 
   propagatedBuildInputs = [
@@ -48,6 +49,7 @@ buildDunePackage rec {
     cstruct-unix
     cmdliner
     fmt
+    mirage-mtime
   ];
 
   meta = with lib; {
