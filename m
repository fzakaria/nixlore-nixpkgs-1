From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: init at 9.0.0
Date: Sun, 24 Aug 2025 03:50:01 +0000
Message-ID: <421047.rc2296494900@nixpkgs.nixlore.dev>
In-Reply-To: <421047.rc2288874714@nixpkgs.nixlore.dev>
References: <421047@nixpkgs.nixlore.dev> <421047.rc2288874714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421047#discussion_r2296494900
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7252,10 +7252,12 @@ with pkgs;
>  
>    gradle_7-unwrapped = callPackage gradle-packages.gradle_7 { };
>    gradle_8-unwrapped = callPackage gradle-packages.gradle_8 { };
> +  gradle_9-unwrapped = callPackage gradle-packages.gradle_9 { };

So far, I have managed to remove three instances of this pattern and introduce one new one :melting_face: 

```diff
diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 7e7eb2d7a1aa..61129cb64de8 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -1,11 +1,14 @@
 {
+  callPackage,
   jdk17,
   jdk21,
   jdk23,
 }:
 
 rec {
-  gen =
+  gen = args: callPackage (gen' args) { };
+
+  gen' =
 
     {
       version,
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01ca7d904597..11c7a9c60d19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6943,19 +6943,13 @@ with pkgs;
   m4 = gnum4;
 
   gnumake = callPackage ../development/tools/build-managers/gnumake { };
-  gradle-packages = import ../development/tools/build-managers/gradle {
-    inherit
-      jdk17
-      jdk21
-      jdk23
-      ;
-  };
+  gradle-packages = callPackage ../development/tools/build-managers/gradle { };
   gradleGen = gradle-packages.gen;
   wrapGradle = callPackage gradle-packages.wrapGradle { };
 
-  gradle_7-unwrapped = callPackage gradle-packages.gradle_7 { };
-  gradle_8-unwrapped = callPackage gradle-packages.gradle_8 { };
-  gradle_9-unwrapped = callPackage gradle-packages.gradle_9 { };
+  gradle_7-unwrapped = gradle-packages.gradle_7;
+  gradle_8-unwrapped = gradle-packages.gradle_8;
+  gradle_9-unwrapped = gradle-packages.gradle_9;
   gradle-unwrapped = gradle_8-unwrapped;
 
```
