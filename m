From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.{landmarks, landmarks-ppx}: 1.4 -> 1.5 Changelog: https://github.com/LexiFi/landmarks/releases/tag/v1.5 Diff: https://github.com/LexiFi/landmarks/compare/v1.4...v1.5
Date: Tue, 01 Jul 2025 08:44:36 +0000
Message-ID: <421428.patch.643d30d2b574@nixpkgs.nixlore.dev>
In-Reply-To: <421428@nixpkgs.nixlore.dev>
References: <421428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421428/commits/643d30d2b5745809991bdfed43edabcb505be2d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60a9e7cc580666542f005396b5e2ab310f32339f)
---
 pkgs/development/ocaml-modules/landmarks/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/landmarks/default.nix b/pkgs/development/ocaml-modules/landmarks/default.nix
index 3a39592a9ecf..b1b8e2911e71 100644
--- a/pkgs/development/ocaml-modules/landmarks/default.nix
+++ b/pkgs/development/ocaml-modules/landmarks/default.nix
@@ -5,16 +5,16 @@
   ocaml,
 }:
 
-buildDunePackage {
+buildDunePackage rec {
   pname = "landmarks";
-  version = "1.4";
+  version = "1.5";
   minimalOCamlVersion = "4.08";
 
   src = fetchFromGitHub {
     owner = "LexiFi";
     repo = "landmarks";
-    rev = "b0c753cd2a4c4aa00dffdd3be187d8ed592fabf7";
-    hash = "sha256-Wpr76JURUFrj7v39rdM/2Lr7boa7nL/bnPEz1vMrmQo";
+    tag = "v${version}";
+    hash = "sha256-eIq02D19OzDOrMDHE1Ecrgk+T6s9vj2X6B2HY+z+K8Q=";
   };
 
   doCheck = lib.versionAtLeast ocaml.version "4.08" && lib.versionOlder ocaml.version "5.0";
