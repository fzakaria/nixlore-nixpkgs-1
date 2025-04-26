From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtdeclarative: fix code-signing on Darwin
Date: Sat, 26 Apr 2025 09:58:46 +0000
Message-ID: <401989.patch.e2b10cdbc01b@nixpkgs.nixlore.dev>
In-Reply-To: <401989@nixpkgs.nixlore.dev>
References: <401989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401989/commits/e2b10cdbc01bc9bb48fa64ac45d6e6665fc3e63d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build tries to sign qmltestrunner, but sometimes it’s already
signed, causing the signing to fail due to an existing signature.
Cherry-pick this patch from upstream to force sign it regardless.

(cherry picked from commit b403bd0b59f14a166a43e7ffda334dac7ac17305)
---
 .../libraries/qt-6/modules/qtdeclarative/default.nix   | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index 66bda00fe566..b5f88766d125 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -7,6 +7,7 @@
   stdenv,
   lib,
   pkgsBuildBuild,
+  fetchpatch2,
 }:
 
 qtModule {
@@ -25,7 +26,14 @@ qtModule {
     ./disable-disk-cache.patch
     # add version specific QML import path
     ./use-versioned-import-path.patch
-  ];
+  ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # The build attempts to sign qmltestrunner, which may already be signed, causing it to fail unless forced.
+      (fetchpatch2 {
+        url = "https://invent.kde.org/qt/qt/qtdeclarative/-/commit/8effbbcefd8cae27cd5da07b4ffe3aa86dad83bf.diff";
+        hash = "sha256-wKrKXdr1ddshpRVIZZ/dsn87wjPXSaoUvXT9edlPtzA=";
+      })
+    ];
 
   cmakeFlags =
     [
