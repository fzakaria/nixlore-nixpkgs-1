From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flutter332, flutter329: add patch
Date: Mon, 12 May 2025 21:27:05 +0000
Message-ID: <406579.patch.09d94451cadc@nixpkgs.nixlore.dev>
In-Reply-To: <406579@nixpkgs.nixlore.dev>
References: <406579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406579/commits/09d94451cadc3bc38b0771b0f9ea834e57483f66
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/default.nix        |  1 +
 .../3_29/patches/gradle-flutter-tools-wrapper.patch   | 11 +++++++++++
 .../3_32/patches/gradle-flutter-tools-wrapper.patch   | 11 +++++++++++
 3 files changed, 23 insertions(+)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index ba42bc3f78ac..a9ce1c6939aa 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -87,6 +87,7 @@ let
                 chmod +w $out/bin
                 mkdir $out/bin/cache
                 cp $out/bin/internal/engine.version $out/bin/cache/engine.stamp
+                touch $out/bin/cache/engine.realm
               '')
             else
               source
diff --git a/pkgs/development/compilers/flutter/versions/3_29/patches/gradle-flutter-tools-wrapper.patch b/pkgs/development/compilers/flutter/versions/3_29/patches/gradle-flutter-tools-wrapper.patch
index de6080efbba8..b579b4b42f8e 100644
--- a/pkgs/development/compilers/flutter/versions/3_29/patches/gradle-flutter-tools-wrapper.patch
+++ b/pkgs/development/compilers/flutter/versions/3_29/patches/gradle-flutter-tools-wrapper.patch
@@ -42,3 +42,14 @@ index 0000000000..b2485c94b4
 +"""
 +
 +includeBuild(dir)
+--- a/packages/flutter_tools/gradle/build.gradle.kts
++++ b/packages/flutter_tools/gradle/build.gradle.kts
+@@ -4,6 +4,8 @@
+ 
+ import org.jetbrains.kotlin.gradle.dsl.JvmTarget
+ 
++gradle.startParameter.projectCacheDir = layout.buildDirectory.dir("cache").get().asFile
++
+ plugins {
+     `java-gradle-plugin`
+     groovy
diff --git a/pkgs/development/compilers/flutter/versions/3_32/patches/gradle-flutter-tools-wrapper.patch b/pkgs/development/compilers/flutter/versions/3_32/patches/gradle-flutter-tools-wrapper.patch
index de6080efbba8..b579b4b42f8e 100644
--- a/pkgs/development/compilers/flutter/versions/3_32/patches/gradle-flutter-tools-wrapper.patch
+++ b/pkgs/development/compilers/flutter/versions/3_32/patches/gradle-flutter-tools-wrapper.patch
@@ -42,3 +42,14 @@ index 0000000000..b2485c94b4
 +"""
 +
 +includeBuild(dir)
+--- a/packages/flutter_tools/gradle/build.gradle.kts
++++ b/packages/flutter_tools/gradle/build.gradle.kts
+@@ -4,6 +4,8 @@
+ 
+ import org.jetbrains.kotlin.gradle.dsl.JvmTarget
+ 
++gradle.startParameter.projectCacheDir = layout.buildDirectory.dir("cache").get().asFile
++
+ plugins {
+     `java-gradle-plugin`
+     groovy
