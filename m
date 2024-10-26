From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] appflowy: update macos archive structure
Date: Sat, 26 Oct 2024 19:18:43 +0000
Message-ID: <351509.patch.91fa9605ef3f@nixpkgs.nixlore.dev>
In-Reply-To: <351509@nixpkgs.nixlore.dev>
References: <351509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351509/commits/91fa9605ef3ff214f8ea7681a04c200a0abd4a24
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- unzip the nested archive
- format with nixfmt
---
 pkgs/by-name/ap/appflowy/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
index 3c752cd74b98..ed142eb48b15 100644
--- a/pkgs/by-name/ap/appflowy/package.nix
+++ b/pkgs/by-name/ap/appflowy/package.nix
@@ -10,6 +10,7 @@
   xdg-user-dirs,
   keybinder3,
   libnotify,
+  unzip,
 }:
 
 let
@@ -38,10 +39,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     stripRoot = false;
   };
 
-  nativeBuildInputs = [
-    makeWrapper
-    copyDesktopItems
-  ] ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ];
+  nativeBuildInputs =
+    [
+      makeWrapper
+      copyDesktopItems
+    ]
+    ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ]
+    ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [ unzip ];
 
   buildInputs = [
     gtk3
@@ -71,6 +75,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
       runHook preInstall
 
+      unzip AppFlowy-${finalAttrs.version}-${dist.urlSuffix}
+
       mkdir -p $out/{Applications,bin}
       cp -r ./AppFlowy.app $out/Applications/
 
