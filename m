From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hdfview: exit on startup
Date: Tue, 18 Nov 2025 16:44:46 +0000
Message-ID: <340048.c3548556840@nixpkgs.nixlore.dev>
In-Reply-To: <340048@nixpkgs.nixlore.dev>
References: <340048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340048#issuecomment-3548556840
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small update:

Even with swt version `S-4.38M3-202511140540` updated at:

- #462254 

And this patch to `hdfview`:

```diff
diff --git i/pkgs/by-name/hd/hdfview/package.nix w/pkgs/by-name/hd/hdfview/package.nix
index d1a0a43f2c38..2633717c2908 100644
--- i/pkgs/by-name/hd/hdfview/package.nix
+++ w/pkgs/by-name/hd/hdfview/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   ant,
   jdk,
+  swt,
   hdf4,
   hdf5,
   makeDesktopItem,
@@ -50,6 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       runHook preBuild
 
+      # TODO: Make this generic per kernel name and architecture
+      # Use our swt
+      cp ${swt}/jars/swt.jar lib/ext/swt/linux/x86_64/swt.jar
       ant createJPackage -Dmachine.arch=${arch}
 
       runHook postBuild
@@ -101,12 +105,5 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ jiegec ];
     mainProgram = "HDFView";
-    # Startup issue is described here:
-    # https://github.com/NixOS/nixpkgs/issues/340048 A possible solution is
-    # suggested here:
-    # https://forum.hdfgroup.org/t/building-hdfview-3-1-0-on-centos-6-swt-library-not-found/5698
-    # But it requires us to update swt, which is a bit hard, the swt update is tracked here:
-    # https://github.com/NixOS/nixpkgs/issues/219771
-    broken = true;
   };
 })
```

Running the resulted `hdfview` produces:

```
pure virtual method called
terminate called without an active exception
SLF4J: Class path contains multiple SLF4J providers.
SLF4J: Found provider [org.slf4j.simple.SimpleServiceProvider@4b952a2d]
SLF4J: Found provider [org.slf4j.nop.NOPServiceProvider@3159c4b8]
SLF4J: See https://www.slf4j.org/codes.html#multiple_bindings for an explanation.
SLF4J: Actual provider is of type [org.slf4j.simple.SimpleServiceProvider@4b952a2d]
Libraries for platform gtk cannot be loaded because of incompatible environment
```
