From: "Edoardo Tenani" <526307+endorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docopts: install shell helper file
Date: Thu, 06 Feb 2025 16:40:58 +0000
Message-ID: <379864.patch.1ece48f26b53@nixpkgs.nixlore.dev>
In-Reply-To: <379864@nixpkgs.nixlore.dev>
References: <379864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379864/commits/1ece48f26b535cf4ed7df45a97a08f75347e2c5c
X-GitHub-Login: endorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docopts includes a shell helper, docopts.sh, that can be sourced
to provide a better interface for shell scripts.

This shell helper is widely used across docopts documentation
as the entry point when developing BASH scripts using docopts.

Install the helper along the compiled binary to allow sourcing.

All binary paths within the helper script are replaced with nix
store absolute paths.
---
 pkgs/by-name/do/docopts/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/by-name/do/docopts/package.nix b/pkgs/by-name/do/docopts/package.nix
index f1f8f4ecffe7..2011cddab929 100644
--- a/pkgs/by-name/do/docopts/package.nix
+++ b/pkgs/by-name/do/docopts/package.nix
@@ -3,6 +3,10 @@
   buildGoModule,
   fetchFromGitHub,
   fetchpatch,
+  bash,
+  gawk,
+  gnugrep,
+  gnused,
 }:
 buildGoModule rec {
   pname = "docopts";
@@ -25,6 +29,30 @@ buildGoModule rec {
 
   vendorHash = "sha256-+pMgaHB69itbQ+BDM7/oaJg3HrT1UN+joJL7BO/2vxE=";
 
+  # Only build the main CLI; json_t and test_json_load are test/helper binaries
+  subPackages = [ "." ];
+
+  # Install docopts.sh in PATH to allow sourcing, and replace any binary reference
+  # with nixpkgs binary paths.
+  postInstall = ''
+    install -D -m 444 $src/docopts.sh $out/bin/docopts.sh
+    substituteInPlace $out/bin/docopts.sh \
+      --replace-fail '#!/usr/bin/env bash' '#!${bash}/bin/bash'
+    # Replace commands only in non-comment lines.
+    while IFS= read -r line; do
+      if [[ "$line" =~ ^[[:space:]]*# ]]; then
+        printf '%s\n' "$line"
+      else
+        line="''${line// awk / ${gawk}/bin/awk }"
+        line="''${line//sed / ${gnused}/bin/sed }"
+        line="''${line// docopts / $out/bin/docopts }"
+        line="''${line//'| grep "'/'| ${gnugrep}/bin/grep "'}"
+        printf '%s\n' "$line"
+      fi
+    done < $out/bin/docopts.sh > $out/bin/docopts.sh.tmp
+    mv $out/bin/docopts.sh.tmp $out/bin/docopts.sh
+  '';
+
   meta = {
     homepage = "https://github.com/docopt/docopts";
     description = "Shell interpreter for docopt, the command-line interface description language";
