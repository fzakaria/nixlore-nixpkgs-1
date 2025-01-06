From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] Revert "buildbot: python3Packages.service-identity: 24.1.0 -> 24.2.0"
Date: Mon, 06 Jan 2025 17:17:22 +0000
Message-ID: <371501.patch.298b99bc6ef4@nixpkgs.nixlore.dev>
In-Reply-To: <371501@nixpkgs.nixlore.dev>
References: <371501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371501/commits/298b99bc6ef4981827aced159820fe548d921e12
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7f9857f4bdb84f223cf97029dcfe33887e2f5b19.

We update the global version now instead.
---
 .../continuous-integration/buildbot/default.nix | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/buildbot/default.nix b/pkgs/development/tools/continuous-integration/buildbot/default.nix
index fc0ab09fd0a4..6a5da56092d8 100644
--- a/pkgs/development/tools/continuous-integration/buildbot/default.nix
+++ b/pkgs/development/tools/continuous-integration/buildbot/default.nix
@@ -3,25 +3,10 @@
   newScope,
   python3,
   recurseIntoAttrs,
-  fetchFromGitHub,
 }:
 # Take packages from self first, then python.pkgs (and secondarily pkgs)
 lib.makeScope (self: newScope (self.python.pkgs // self)) (self: {
-  python = python3.override {
-    self = self.python;
-    packageOverrides = self: super: {
-      service-identity = super.service-identity.overridePythonAttrs (oldAttrs: {
-        version = "24.2.0";
-        src = fetchFromGitHub {
-          owner = "pyca";
-          repo = "service-identity";
-          tag = "24.2.0";
-          hash = "sha256-onxCUWqGVeenLqB5lpUpj3jjxTM61ogXCQOGnDnClT4=";
-        };
-        checkInputs = [ super.pyopenssl ];
-      });
-    };
-  };
+  python = python3;
 
   buildbot-pkg = self.callPackage ./pkg.nix { };
 
