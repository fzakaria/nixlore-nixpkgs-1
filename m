From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse3: don't build examples
Date: Fri, 20 Jun 2025 13:27:58 +0000
Message-ID: <418444.patch.589c3fa0db8c@nixpkgs.nixlore.dev>
In-Reply-To: <418444@nixpkgs.nixlore.dev>
References: <418444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418444/commits/589c3fa0db8cba6ec4ea6c221385180ee3065402
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow-up to #417899
---
 pkgs/os-specific/linux/fuse/common.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
index 7b8bb3b4d631..77ddb5f49ff7 100644
--- a/pkgs/os-specific/linux/fuse/common.nix
+++ b/pkgs/os-specific/linux/fuse/common.nix
@@ -76,17 +76,12 @@ stdenv.mkDerivation rec {
     "man"
   ] ++ lib.optional isFuse3 "udev";
 
-  mesonFlags = lib.optionals isFuse3 (
-    [
-      "-Dudevrulesdir=/udev/rules.d"
-      "-Duseroot=false"
-      "-Dinitscriptdir="
-    ]
-    # examples fail to build on musl
-    # error: ‘RENAME_NOREPLACE’ was not declared in this scope
-    # lib.optionals instead of lib.mesonBool to avoid rebuilds
-    ++ lib.optionals (stdenv.hostPlatform.isMusl) [ "-Dexamples=false" ]
-  );
+  mesonFlags = lib.optionals isFuse3 [
+    "-Dudevrulesdir=/udev/rules.d"
+    "-Duseroot=false"
+    "-Dinitscriptdir="
+    "-Dexamples=false" # examples fail on musl and are just generally useless
+  ];
 
   # Ensure that FUSE calls the setuid wrapper, not
   # $out/bin/fusermount. It falls back to calling fusermount in
