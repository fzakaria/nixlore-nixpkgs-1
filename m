From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFlutterApplication: add macos support
Date: Thu, 16 May 2024 02:19:14 +0000
Message-ID: <311848.c2113875089@nixpkgs.nixlore.dev>
In-Reply-To: <311848@nixpkgs.nixlore.dev>
References: <311848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311848#issuecomment-2113875089
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was my approach for providing plutil
```diff
diff --git a/pkgs/development/compilers/flutter/flutter-tools.nix b/pkgs/development/compilers/flutter/flutter-tools.nix
index cf35ed8cbc45..2cc55e826d3f 100644
--- a/pkgs/development/compilers/flutter/flutter-tools.nix
+++ b/pkgs/development/compilers/flutter/flutter-tools.nix
@@ -9,6 +9,7 @@
 , flutterSrc
 , patches ? [ ]
 , pubspecLock
+, xcbuild
 }:
 
 buildDartApplication.override { inherit dart; } rec {
@@ -30,6 +31,8 @@ buildDartApplication.override { inherit dart; } rec {
   + lib.optionalString stdenv.isDarwin ''
     substituteInPlace lib/src/ios/xcodeproj.dart \
       --replace-fail arm64e arm64
+    substituteInPlace lib/src/ios/plist_parser.dart \
+      --replace-fail '/usr/bin/plutil' '${xcbuild}/bin/plutil'
   '';
 
   # When the JIT snapshot is being built, the application needs to run.

```
