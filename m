From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: postpone optionsDocBook deprecation one release cycle
Date: Sun, 26 Nov 2023 10:18:37 +0000
Message-ID: <270093.patch.18f06f0017cb@nixpkgs.nixlore.dev>
In-Reply-To: <270093@nixpkgs.nixlore.dev>
References: <270093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270093/commits/18f06f0017cb10419aae30df004fa2170d3bc1ba
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* home-manager still depends on it, see
  https://github.com/nix-community/home-manager/issues/4273.
* The deprecation warning should (ideally) be targeting developers, but
  currently all home-manager users get it. (It's not nice to show
  warnings to users that aren't in a position to do something about it.)
* With this patch, the warning keeps beeing emitted on nixpkgs-unstable,
  but silenced for NixOS 24.11.
---
 nixos/lib/make-options-doc/default.nix | 35 +++++++++++++++-----------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index 99515b5b8276..b889a8547cc9 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -157,19 +157,24 @@ in rec {
       echo "file json-br $dst/options.json.br" >> $out/nix-support/hydra-build-products
     '';
 
-  optionsDocBook = lib.warn "optionsDocBook is deprecated since 23.11 and will be removed in 24.05"
-    (pkgs.runCommand "options-docbook.xml" {
-      nativeBuildInputs = [
-        pkgs.nixos-render-docs
-      ];
-    } ''
-      nixos-render-docs -j $NIX_BUILD_CORES options docbook \
-        --manpage-urls ${pkgs.path + "/doc/manpage-urls.json"} \
-        --revision ${lib.escapeShellArg revision} \
-        --document-type ${lib.escapeShellArg documentType} \
-        --varlist-id ${lib.escapeShellArg variablelistId} \
-        --id-prefix ${lib.escapeShellArg optionIdPrefix} \
-        ${optionsJSON}/share/doc/nixos/options.json \
-        "$out"
-    '');
+  optionsDocBook =
+    let
+      odxml = (pkgs.runCommand "options-docbook.xml" {
+        nativeBuildInputs = [
+          pkgs.nixos-render-docs
+        ];
+      } ''
+        nixos-render-docs -j $NIX_BUILD_CORES options docbook \
+          --manpage-urls ${pkgs.path + "/doc/manpage-urls.json"} \
+          --revision ${lib.escapeShellArg revision} \
+          --document-type ${lib.escapeShellArg documentType} \
+          --varlist-id ${lib.escapeShellArg variablelistId} \
+          --id-prefix ${lib.escapeShellArg optionIdPrefix} \
+          ${optionsJSON}/share/doc/nixos/options.json \
+          "$out"
+      '');
+    in
+      if lib.versionAtLeast lib.trivial.release "24.05"
+      then lib.warn "optionsDocBook is deprecated since 24.05 and will be removed in 24.11" odxml
+      else odxml;
 }
