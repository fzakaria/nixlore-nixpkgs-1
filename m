From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt-6: use makeScopeWithSplicing properly
Date: Thu, 02 Nov 2023 07:18:23 +0000
Message-ID: <264959.patch.4e7437281b8e@nixpkgs.nixlore.dev>
In-Reply-To: <264959@nixpkgs.nixlore.dev>
References: <264959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264959/commits/4e7437281b8ed82ba3c208ba20ebad6933ee0d45
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This implements @Artturin's suggestion from 341e6fd558abd.  This
commit should cause no eval changes on native builds.
---
 pkgs/development/libraries/qt-6/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 6629f618a2e6..51c5cc89ba80 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -15,6 +15,9 @@
   # options
 , developerBuild ? false
 , debug ? false
+
+, splicePackages
+, generateSplicesForMkScope
 }:
 
 let
@@ -174,16 +177,20 @@ let
         } ./hooks/qmake-hook.sh;
     };
 
-  # TODO(@Artturin): convert to makeScopeWithSplicing'
-  # simple example of how to do that in 5568a4d25ca406809530420996d57e0876ca1a01
-  baseScope = lib.makeScope newScope addPackages;
 
-  bootstrapScope = baseScope.overrideScope'(final: prev: {
+  baseScope = lib.makeScopeWithSplicing' {
+    inherit splicePackages newScope;
+  } {
+    otherSplices = generateSplicesForMkScope "qt6";
+    f = addPackages;
+  };
+
+  bootstrapScope = baseScope.overrideScope (final: prev: {
     qtbase = prev.qtbase.override { qttranslations = null; };
     qtdeclarative = null;
   });
 
-  finalScope = baseScope.overrideScope'(final: prev: {
+  finalScope = baseScope.overrideScope (final: prev: {
     qttranslations = bootstrapScope.qttranslations;
   });
 in finalScope
