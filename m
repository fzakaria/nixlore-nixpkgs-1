From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen: add aarch64-linux to platforms
Date: Sun, 29 Sep 2024 02:25:08 +0000
Message-ID: <345217.patch.b6459212c91e@nixpkgs.nixlore.dev>
In-Reply-To: <345217@nixpkgs.nixlore.dev>
References: <345217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345217/commits/b6459212c91eb2d63f1e6e1a6538e999d17532bc
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/xen/generic/default.nix            | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
index 250e5a41bfc1..691d49fb9707 100644
--- a/pkgs/applications/virtualization/xen/generic/default.nix
+++ b/pkgs/applications/virtualization/xen/generic/default.nix
@@ -57,6 +57,9 @@ versionDefinition:
   withEFI ? true,
   binutils-unwrapped,
 
+  # ARM
+  dtc,
+
   # Documentation
   pandoc,
 
@@ -381,7 +384,8 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.lists.optional withInternalOVMF nasm
     ++ lib.lists.optional withFlask checkpolicy
-    ++ lib.lists.optional (lib.strings.versionOlder version "4.19") systemdMinimal;
+    ++ lib.lists.optional (lib.strings.versionOlder version "4.19") systemdMinimal
+    ++ lib.lists.optional stdenv.targetPlatform.isAarch64 dtc;
 
   configureFlags =
     [
@@ -717,8 +721,9 @@ stdenv.mkDerivation (finalAttrs: {
 
         mainProgram = "xl";
 
-        # Evaluates to x86_64-linux.
-        platforms = lib.lists.intersectLists lib.platforms.linux lib.platforms.x86_64;
+        # Evaluates to [x86_64-linux aarch64-linux].
+        platforms = lib.lists.intersectLists lib.platforms.linux
+          (lib.platforms.x86_64 ++ lib.platforms.aarch64);
 
       }
     else
