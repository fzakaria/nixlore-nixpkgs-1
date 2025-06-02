From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Mon, 02 Jun 2025 01:54:30 +0000
Message-ID: <413097.patch.a51a17618dbb@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097/commits/a51a17618dbbe469ddfb109e65678346a6db0bbd
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example usage:

    $ ./ci/eval/compare/get-nixos-module-maintainers.nix --arg moduleFname nixos/modules/services/misc/polaris.nix
    {"maintainers":[{"email":"pbsds@hotmail.com","github":"pbsds","githubId":140964,"matrix":"@pederbs:pvv.ntnu.no","name":"Peder Bergebakken Sundt"}],"teams":[]}

    $ ./ci/eval/compare/get-nixos-module-maintainers.nix --arg moduleFname nixos/modules/services/misc/polaris.nix  | jq '.maintainers[] | .github' -r
    pbsds
---
 .../compare/get-nixos-module-maintainers.nix  | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100755 ci/eval/compare/get-nixos-module-maintainers.nix

diff --git a/ci/eval/compare/get-nixos-module-maintainers.nix b/ci/eval/compare/get-nixos-module-maintainers.nix
new file mode 100755
index 000000000000..24bf2089f6b9
--- /dev/null
+++ b/ci/eval/compare/get-nixos-module-maintainers.nix
@@ -0,0 +1,56 @@
+#!/usr/bin/env -S nix-instantiate --eval --strict --json
+/**
+  This script evaluates by default the 'meta.maintainers' and `meta.teams` of the target nixos module file and prints it as json.
+  Pipe the output through `jq '.maintainers + [.teams[].members[]] | .[] | .github' -r` to retrieve github user names
+  This script is a best-effort evaluation and makes no guarantee of being able to extract the maintainers from all files.
+  The only files we require to not cause an evaluation failure are the ones listed in `nixos/modules/module-list.nix`
+
+  Usage:
+
+    ./ci/eval/compare/get-nixos-module-maintainers.nix --arg moduleFname nixos/modules/<SOME_MODULE>
+  or
+    ./ci/eval/compare/get-nixos-module-maintainers.nix --arg moduleFname nixos/modules/<SOME_MODULE> | jq '.maintainers + [.teams[].members[]] | .[] | .github' -r
+*/
+
+{
+  pkgs ? import ../../../. { },
+  lib ? pkgs.lib,
+  # path to the nixos module to eval
+  moduleFname,
+  # change this if you want to retrieve something other than .meta.maintainers/teams
+  attrGetter ? module: {
+    maintainers = module.config.meta.maintainers or module.meta.maintainers or [ ];
+    teams = module.config.meta.teams or module.meta.teams or [ ];
+  },
+}:
+
+let
+  module = (
+    # This evaluator relies heavily on lazy-eval,
+    # and is loosely based on nixos/lib/eval-config.nix
+    lib.fix (
+      config:
+      let
+        moduleFunc = import moduleFname;
+        inputs = {
+          inherit config pkgs lib;
+          modulesPath = ./nixos/modules;
+          options = config.options or { };
+          utils = import nixos/lib/utils.nix { inherit lib config pkgs; };
+          modules = [ ];
+          baseModules = [ ];
+          extraModules = [ ];
+          specialArgs = { };
+          inherit (pkgs) buildEnv;
+        };
+      in
+      if !lib.isFunction moduleFunc then
+        moduleFunc
+      else
+        # The lib.intersectAttrs filtering also enable evaluating many 'runTest'-based nixos tests.
+        # Missing inputs become either "true" or "false" (i.e. the output from lib.functionArgs)
+        moduleFunc (lib.functionArgs moduleFunc // lib.intersectAttrs (lib.functionArgs moduleFunc) inputs)
+    )
+  );
+in
+attrGetter module
