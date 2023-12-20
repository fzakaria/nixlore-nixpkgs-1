From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove isNull where it decreases readability and code understanding
Date: Wed, 20 Dec 2023 02:14:49 +0000
Message-ID: <275548.patch.bcd87fe503ba@nixpkgs.nixlore.dev>
In-Reply-To: <275548@nixpkgs.nixlore.dev>
References: <275548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275548/commits/bcd87fe503baff00705492447071249c66eaadc9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset/internal.nix                                    | 2 +-
 nixos/modules/config/ldso.nix                               | 6 +++---
 nixos/modules/programs/neovim.nix                           | 2 +-
 pkgs/development/beam-modules/build-mix.nix                 | 2 +-
 .../tools/continuous-integration/github-runner/default.nix  | 2 +-
 pkgs/tools/networking/maubot/wrapper.nix                    | 2 +-
 6 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index 4059d2e24426..b6506b32e325 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -317,7 +317,7 @@ rec {
 
       # If all subtrees are fully excluded or empty directories, return null.
       # This takes advantage of the fact that empty directories can be represented as excluded directories
-      else if all (value: isNull value || value == "emptyDir") subtreeValues then
+      else if all (value: value == null || value == "emptyDir") subtreeValues then
         null
 
       # Mix of included and excluded entries
diff --git a/nixos/modules/config/ldso.nix b/nixos/modules/config/ldso.nix
index 72ae3958d886..e2a66d2aa3af 100644
--- a/nixos/modules/config/ldso.nix
+++ b/nixos/modules/config/ldso.nix
@@ -32,20 +32,20 @@ in {
 
   config = {
     assertions = [
-      { assertion = isNull config.environment.ldso32 || pkgs.stdenv.isx86_64;
+      { assertion = config.environment.ldso32 == null || pkgs.stdenv.isx86_64;
         message = "Option environment.ldso32 currently only works on x86_64.";
       }
     ];
 
     systemd.tmpfiles.rules = (
-      if isNull config.environment.ldso then [
+      if config.environment.ldso == null then [
         "r /${libDir}/${ldsoBasename} - - - - -"
       ] else [
         "d /${libDir} 0755 root root - -"
         "L+ /${libDir}/${ldsoBasename} - - - - ${config.environment.ldso}"
       ]
     ) ++ optionals pkgs.stdenv.isx86_64 (
-      if isNull config.environment.ldso32 then [
+      if config.environment.ldso32 == null then [
         "r /${libDir32}/${ldsoBasename32} - - - - -"
       ] else [
         "d /${libDir32} 0755 root root - -"
diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
index 77abec7ef7e9..8a6f4907ef5b 100644
--- a/nixos/modules/programs/neovim.nix
+++ b/nixos/modules/programs/neovim.nix
@@ -160,7 +160,7 @@ in
           (value // {
             target = "xdg/nvim/${value.target}";
           })
-          (optionals (isNull value.source) [ "source" ]);
+          (optionals (value.source == null) [ "source" ]);
       })
       cfg.runtime));
 
diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index d61b5e91556b..1acd1090a56f 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -61,7 +61,7 @@ let
       runHook preConfigure
 
       ${./mix-configure-hook.sh}
-      ${lib.optionalString (!isNull appConfigPath)
+      ${lib.optionalString (appConfigPath != null)
       # Due to https://hexdocs.pm/elixir/main/Config.html the config directory
       # of a library seems to be not considered, as config is always
       # application specific. So we can safely delete it.
diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
index c0c15a121738..e50cf8dc9dcc 100644
--- a/pkgs/development/tools/continuous-integration/github-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/github-runner/default.nix
@@ -97,7 +97,7 @@ buildDotnetModule rec {
                 'true'
   '';
 
-  DOTNET_SYSTEM_GLOBALIZATION_INVARIANT = isNull glibcLocales;
+  DOTNET_SYSTEM_GLOBALIZATION_INVARIANT = glibcLocales == null;
   LOCALE_ARCHIVE = lib.optionalString (!DOTNET_SYSTEM_GLOBALIZATION_INVARIANT) "${glibcLocales}/lib/locale/locale-archive";
 
   postConfigure = ''
diff --git a/pkgs/tools/networking/maubot/wrapper.nix b/pkgs/tools/networking/maubot/wrapper.nix
index 6f4c577110be..322d8f4d3fea 100644
--- a/pkgs/tools/networking/maubot/wrapper.nix
+++ b/pkgs/tools/networking/maubot/wrapper.nix
@@ -36,7 +36,7 @@ let wrapper = { pythonPackages ? (_: [ ]), plugins ? (_: [ ]), baseConfig ? null
           # XXX: would patching maubot be better? See:
           # https://github.com/maubot/maubot/blob/75879cfb9370aade6fa0e84e1dde47222625139a/maubot/server.py#L106
           server.override_resource_path =
-            if builtins.isNull (baseConfig.server.override_resource_path or null)
+            if (baseConfig.server.override_resource_path or null) == null
             then "${unwrapped}/${python3.sitePackages}/maubot/management/frontend/build"
             else baseConfig.server.override_resource_path;
         })} $out/${python3.sitePackages}/maubot/example-config.yaml
