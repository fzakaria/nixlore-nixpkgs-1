From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] libsForQt5.qttools: Reorder outputs vs propagatedBuildInputs
Date: Wed, 11 Sep 2024 07:40:02 +0000
Message-ID: <341158.patch.62934e6beda4@nixpkgs.nixlore.dev>
In-Reply-To: <341158@nixpkgs.nixlore.dev>
References: <341158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341158/commits/62934e6beda42c01a5cbfe512babe34c722bb517
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We usually order them the other way around.
---
 pkgs/development/libraries/qt-5/modules/qttools.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qttools.nix b/pkgs/development/libraries/qt-5/modules/qttools.nix
index b55c5329ee7a..4554cb5cb3c9 100644
--- a/pkgs/development/libraries/qt-5/modules/qttools.nix
+++ b/pkgs/development/libraries/qt-5/modules/qttools.nix
@@ -9,16 +9,18 @@
 
 qtModule {
   pname = "qttools";
-  propagatedBuildInputs = [
-    qtbase
-    qtdeclarative
-  ];
+
   outputs = [
     "out"
     "dev"
     "bin"
   ];
 
+  propagatedBuildInputs = [
+    qtbase
+    qtdeclarative
+  ];
+
   patches = [
     # fixQtBuiltinPaths overwrites builtin paths we should keep
     (substituteAll {
