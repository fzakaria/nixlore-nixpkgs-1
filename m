From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab.assets: use yarnConfigHook
Date: Wed, 05 Mar 2025 15:32:03 +0000
Message-ID: <387318.patch.84e349f5fcf4@nixpkgs.nixlore.dev>
In-Reply-To: <387318@nixpkgs.nixlore.dev>
References: <387318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387318/commits/84e349f5fcf4e59d3559b03821a4fc014319e05e
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gitlab/default.nix     | 34 +++++--------------
 1 file changed, 8 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index fc0c34474d4f..ca0d4088569b 100644
--- a/pkgs/applications/version-management/gitlab/default.nix
+++ b/pkgs/applications/version-management/gitlab/default.nix
@@ -4,7 +4,7 @@
   defaultGemConfig,
   fetchFromGitLab,
   fetchYarnDeps,
-  fixup-yarn-lock,
+  yarnConfigHook,
   git,
   gitlabEnterprise ? false,
   lib,
@@ -16,7 +16,6 @@
   ruby_3_3,
   stdenv,
   tzdata,
-  yarn,
 
   # gem dependencies:
   # gitlab-glfm-markdown
@@ -151,10 +150,9 @@ let
       rubyEnv.wrappedRuby
       rubyEnv.bundler
       nodejs_20
-      yarn
       git
       cacert
-      fixup-yarn-lock
+      yarnConfigHook
     ];
 
     patches = [
@@ -176,9 +174,7 @@ let
     SKIP_YARN_INSTALL = 1;
     NODE_OPTIONS = "--max-old-space-size=8192";
 
-    configurePhase = ''
-      runHook preConfigure
-
+    postConfigure = ''
       # Some rake tasks try to run yarn automatically, which won't work
       rm lib/tasks/yarn.rake
 
@@ -186,32 +182,18 @@ let
       mv config/database.yml.postgresql config/database.yml
       mv config/gitlab.yml.example config/gitlab.yml
 
-      # Yarn and bundler wants a real home directory to write cache, config, etc to
-      export HOME=$NIX_BUILD_TOP/fake_home
-
-      # Make yarn install packages from our offline cache, not the registry
-      yarn config --offline set yarn-offline-mirror $yarnOfflineCache
-
-      # Fixup "resolved"-entries in yarn.lock to match our offline cache
-      fixup-yarn-lock yarn.lock
-
-      yarn install --offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive
-
-      patchShebangs node_modules/
       patchShebangs scripts/frontend/
+    '';
+
+    buildPhase = ''
+      runHook preBuild
 
-      # TODO: Try to remove --ignore-scripts
+      # TODO: Try to yarn install without --ignore-scripts
       # Needed for the js dependency pinia to work
       pushd node_modules/vue-demi
       yarn run postinstall
       popd
 
-      runHook postConfigure
-    '';
-
-    buildPhase = ''
-      runHook preBuild
-
       bundle exec rake gitlab:assets:compile RAILS_ENV=production NODE_ENV=production SKIP_YARN_INSTALL=true
 
       runHook postBuild
