From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_08/10]_ocamlPackages.kafka:_disable_for_OCaml_=E2=89=A5_?= =?utf-8?q?5.0?=
Date: Wed, 09 Apr 2025 20:37:15 +0000
Message-ID: <397478.patch.1e875f02041b@nixpkgs.nixlore.dev>
In-Reply-To: <397478@nixpkgs.nixlore.dev>
References: <397478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397478/commits/1e875f02041bcfee2e3801eaf7e6fdb6561dfdfa
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/kafka/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ocaml-modules/kafka/default.nix b/pkgs/development/ocaml-modules/kafka/default.nix
index 383e4db25dae..595381ca2873 100644
--- a/pkgs/development/ocaml-modules/kafka/default.nix
+++ b/pkgs/development/ocaml-modules/kafka/default.nix
@@ -1,11 +1,15 @@
 {
   lib,
   fetchurl,
+  ocaml,
   buildDunePackage,
   rdkafka,
   zlib,
 }:
 
+lib.throwIf (lib.versionAtLeast ocaml.version "5.0")
+  "kafka is not available for OCaml ${ocaml.version}"
+
 buildDunePackage rec {
   pname = "kafka";
   version = "0.5";
