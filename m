From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/32] buildDartApplication: Document nix-shell usage
Date: Wed, 25 Oct 2023 13:49:32 +0000
Message-ID: <263345.patch.7c9b75478461@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345/commits/7c9b7547846189255b2f37eb604be2d2fd2000f8
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/dart.section.md | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
index 520178de26ec..5c279a14170e 100644
--- a/doc/languages-frameworks/dart.section.md
+++ b/doc/languages-frameworks/dart.section.md
@@ -38,6 +38,18 @@ buildDartApplication rec {
 }
 ```
 
+### Usage with nix-shell
+
+As `buildDartApplication` provides dependencies instead of `pub get`, Dart needs to be explicitly told where to find them.
+
+Run the following commands in the source directory to configure Dart appropriately.
+Do not use `pub` after doing so; it will download the dependencies itself and overwrite these changes.
+
+```bash
+cp --no-preserve=all "$pubspecLockFilePath" pubspec.lock
+mkdir -p .dart_tool && cp --no-preserve=all "$packageConfig" .dart_tool/package_config.json
+```
+
 ## Flutter applications {#ssec-dart-flutter}
 
 The function `buildFlutterApplication` builds Flutter applications.
@@ -62,4 +74,8 @@ flutter.buildFlutterApplication {
   pubspecLock = lib.importJSON ./pubspec.lock.json;
   depsListFile = ./deps.json;
 }
+
+### Usage with nix-shell
+
+See the [Dart documentation](#ssec-dart-applications) nix-shell instructions.
 ```
