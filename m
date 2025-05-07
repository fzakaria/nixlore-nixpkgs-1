From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocaml-lsp: add ocamlformat-rpc to $PATH
Date: Wed, 07 May 2025 16:02:20 +0000
Message-ID: <404965.patch.1453afc1722b@nixpkgs.nixlore.dev>
In-Reply-To: <404965@nixpkgs.nixlore.dev>
References: <404965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404965/commits/1453afc1722b0688b9757b1d2e718c62b6e88ec4
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required to not get errors from editors — specifically in projects *not*
using ocamlformat.
---
 .../ocaml-modules/ocaml-lsp/default.nix        | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/default.nix b/pkgs/development/ocaml-modules/ocaml-lsp/default.nix
index fe4d5e5fa1aa..6a79694592b2 100644
--- a/pkgs/development/ocaml-modules/ocaml-lsp/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/default.nix
@@ -15,6 +15,8 @@
   astring,
   camlp-streams,
   base,
+  runCommand,
+  ocamlformat,
 }:
 
 # Freeze ocaml-lsp-version at 1.17.0 for OCaml 5.0
@@ -79,7 +81,21 @@ buildDunePackage rec {
   nativeBuildInputs = [ makeWrapper ];
 
   postInstall = ''
-    wrapProgram $out/bin/ocamllsp --prefix PATH : ${dot-merlin-reader}/bin
+    wrapProgram $out/bin/ocamllsp --prefix PATH : ${
+      lib.makeBinPath [
+        dot-merlin-reader
+        # If ocamlformat-rpc is missing, users will get annoying plugin
+        # warnings. The binary must be copied from ocamlformat since if the
+        # whole bin directory is on the path, it will include *both*
+        # ocamlformat & ocamlformat-rpc. This has adverse side effects since if
+        # ocamlformat is found, files will then be automatically formatted with
+        # this ocamlformat — however, not all projects use ocamlformat.
+        (runCommand "extract-ocamlformat-rpc-bin" { } ''
+          mkdir -p $out/bin
+          cp ${lib.getBin ocamlformat}/bin/ocamlformat-rpc $out/bin/
+        '')
+      ]
+    }
   '';
 
   meta = lsp.meta // {
