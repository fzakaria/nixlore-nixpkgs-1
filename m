From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtdeclarative: nixfmt
Date: Sat, 26 Apr 2025 15:41:40 +0000
Message-ID: <402065.patch.8869ee4d5c2f@nixpkgs.nixlore.dev>
In-Reply-To: <402065@nixpkgs.nixlore.dev>
References: <402065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402065/commits/8869ee4d5c2f957efa230a11b30df723f943e5ef
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qt-6/modules/qtdeclarative/default.nix          | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index b5f88766d125..98f59e94943f 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -21,12 +21,13 @@ qtModule {
   ];
   strictDeps = true;
 
-  patches = [
-    # prevent headaches from stale qmlcache data
-    ./disable-disk-cache.patch
-    # add version specific QML import path
-    ./use-versioned-import-path.patch
-  ]
+  patches =
+    [
+      # prevent headaches from stale qmlcache data
+      ./disable-disk-cache.patch
+      # add version specific QML import path
+      ./use-versioned-import-path.patch
+    ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # The build attempts to sign qmltestrunner, which may already be signed, causing it to fail unless forced.
       (fetchpatch2 {
