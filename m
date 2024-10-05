From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/buildbot: use python version used of the buildbot package
Date: Sat, 05 Oct 2024 11:21:48 +0000
Message-ID: <346645.patch.0a5607d5d065@nixpkgs.nixlore.dev>
In-Reply-To: <346645@nixpkgs.nixlore.dev>
References: <346645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346645/commits/0a5607d5d0653426af1eb4814f226e484158012e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the buildbot package can be overwritten, it can be build against a
different python version.
This pull request makes sure we don't use the wrong python version.
This makes using buildbot-nix easier for both nixpkgs unstable and
nixpkgs stable.
---
 .../modules/services/continuous-integration/buildbot/master.nix | 2 +-
 .../tools/continuous-integration/buildbot/master.nix            | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
index 300e4e72a01e..b4cad5ee23c1 100644
--- a/nixos/modules/services/continuous-integration/buildbot/master.nix
+++ b/nixos/modules/services/continuous-integration/buildbot/master.nix
@@ -4,7 +4,7 @@ let
   cfg = config.services.buildbot-master;
   opt = options.services.buildbot-master;
 
-  package = pkgs.python3.pkgs.toPythonModule cfg.package;
+  package = cfg.package.python.pkgs.toPythonModule cfg.package;
   python = package.pythonModule;
 
   escapeStr = lib.escape [ "'" ];
diff --git a/pkgs/development/tools/continuous-integration/buildbot/master.nix b/pkgs/development/tools/continuous-integration/buildbot/master.nix
index 904c5af636d1..8f43d02f1d66 100644
--- a/pkgs/development/tools/continuous-integration/buildbot/master.nix
+++ b/pkgs/development/tools/continuous-integration/buildbot/master.nix
@@ -160,7 +160,7 @@ buildPythonApplication rec {
   '';
 
   passthru = {
-    inherit withPlugins;
+    inherit withPlugins python;
     updateScript = ./update.sh;
   } // lib.optionalAttrs stdenv.hostPlatform.isLinux {
     tests = {
