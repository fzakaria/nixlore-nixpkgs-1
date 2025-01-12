From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astal: init at 0-unstable-2025-01-12
Date: Sun, 12 Jan 2025 16:56:46 +0000
Message-ID: <368338.rc1912492221@nixpkgs.nixlore.dev>
In-Reply-To: <368338.patch.95701b57c45e@nixpkgs.nixlore.dev>
References: <368338@nixpkgs.nixlore.dev> <368338.patch.95701b57c45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368338#discussion_r1912492221
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/astal/modules/gjs.nix b/pkgs/development/libraries/astal/modules/gjs.nix

To fix the build with strictDeps = true. #178468
```diff
diff --git a/pkgs/development/libraries/astal/modules/gjs.nix b/pkgs/development/libraries/astal/modules/gjs.nix
index 4803cf515334..1600d72487a3 100644
--- a/pkgs/development/libraries/astal/modules/gjs.nix
+++ b/pkgs/development/libraries/astal/modules/gjs.nix
@@ -1,6 +1,7 @@
 {
   buildAstalModule,
   astal3,
+  glib,
   io,
 
   meson,
@@ -15,12 +16,14 @@
   {
     # Remove all unused here inputs
     nativeBuildInputs = [
-      astal3
-      io
-
       meson
       ninja
       pkg-config
     ];
+    buildInputs = [
+      astal3
+      glib
+      io
+    ];
     propagatedBuildInputs = [ ];
   }
```
