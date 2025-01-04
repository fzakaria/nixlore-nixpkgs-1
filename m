From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mdx: disable test for darwin sandbox
Date: Sat, 04 Jan 2025 21:40:03 +0000
Message-ID: <370976.patch.eb983b06834a@nixpkgs.nixlore.dev>
In-Reply-To: <370976@nixpkgs.nixlore.dev>
References: <370976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370976/commits/eb983b06834a3835469278ca2eab7bd78b3cd524
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice(0) returns EPERM in the darwin sandbox. Remove the call to
`Unix.nice` on darwin to just return 0
---
 pkgs/development/ocaml-modules/mdx/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/mdx/default.nix b/pkgs/development/ocaml-modules/mdx/default.nix
index aa9f43a7e4aa..2fbc33e6cde2 100644
--- a/pkgs/development/ocaml-modules/mdx/default.nix
+++ b/pkgs/development/ocaml-modules/mdx/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildDunePackage, ocaml, findlib
+{ stdenv, lib, fetchurl, buildDunePackage, ocaml, findlib
 , alcotest
 , astring, cppo, fmt, logs, ocaml-version, camlp-streams, lwt, re, csexp
 , gitUpdater
@@ -15,6 +15,12 @@ buildDunePackage rec {
     hash = "sha256-wtpY19UYLxXARvsyC7AsFmAtLufLmfNJ4/SEHCY2UCk=";
   };
 
+  # nice fails in darwin sandbox with EPERM
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace test/bin/mdx-test/expect/os_type/test-case.md \
+      --replace-fail Unix.nice ""
+  '';
+
   nativeBuildInputs = [ cppo ];
   propagatedBuildInputs = [
     astring fmt logs csexp ocaml-version camlp-streams re findlib
