From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtdeclarative: Backport patch to fix qmlsc crash on "if + for"
Date: Sun, 13 Apr 2025 07:57:38 +0000
Message-ID: <398296.patch.ae09996c0343@nixpkgs.nixlore.dev>
In-Reply-To: <398296@nixpkgs.nixlore.dev>
References: <398296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398296/commits/ae09996c03436c88cb25a42e2912c72e220e2e51
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtdeclarative/default.nix       | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index fe554c46e2a3..1d8e5fbf6dc4 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -10,6 +10,7 @@
   lib,
   pkgsBuildBuild,
   replaceVars,
+  fetchpatch2,
 }:
 
 qtModule {
@@ -37,6 +38,12 @@ qtModule {
     })
     # add version specific QML import path
     ./use-versioned-import-path.patch
+    # Backport patch to fix qmlsc crash on "if + for"
+    # FIXME: remove for 6.9.1
+    (fetchpatch2 {
+      url = "https://github.com/qt/qtdeclarative/commit/d1aa2e8466bab73c3e4d120356238b482b55f02a.patch";
+      hash = "sha256-uD3OM6Abt5O6txAjhYPY2wTlz5ZWfD7s5bsfqeOB0W0=";
+    })
   ];
 
   preConfigure =
