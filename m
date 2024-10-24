From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbot: get rid of python overrides
Date: Thu, 24 Oct 2024 06:00:57 +0000
Message-ID: <350860.patch.0a4ee602e835@nixpkgs.nixlore.dev>
In-Reply-To: <350860@nixpkgs.nixlore.dev>
References: <350860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350860/commits/0a4ee602e8353602654c124dbcd22a36fc01ed8b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we only had moto overriden because we needed to rebuild some other
libraries. This is no longer the case.
---
 .../tools/continuous-integration/buildbot/default.nix  | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/buildbot/default.nix b/pkgs/development/tools/continuous-integration/buildbot/default.nix
index ebf6b0fcea15..07b18f692313 100644
--- a/pkgs/development/tools/continuous-integration/buildbot/default.nix
+++ b/pkgs/development/tools/continuous-integration/buildbot/default.nix
@@ -5,15 +5,7 @@
 }:
 # Take packages from self first, then python.pkgs (and secondarily pkgs)
 lib.makeScope (self: newScope (self.python.pkgs // self)) (self: {
-  python = python3.override {
-    self = self.python;
-    packageOverrides = self: super: {
-      moto = super.moto.overridePythonAttrs (oldAttrs: {
-        # a lot of tests -> very slow, we already build them when building python packages
-        doCheck = false;
-      });
-    };
-  };
+  python = python3;
 
   buildbot-pkg = self.callPackage ./pkg.nix { };
 
