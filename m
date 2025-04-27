From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Sun, 27 Apr 2025 13:52:16 +0000
Message-ID: <402086.c2833470424@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2833470424
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell maintainers/scripts/update.nix --argstr package pkl.mitmCache` seems to fail (only relevant bit):
```
Cannot find a Java installation on your machine (Linux 6.12.24 amd64) matching: {languageVersion=21, vendor=Eclipse Temurin, implementation=vendor-specific}. 
Some toolchain resolvers had provisioning failures: foojay (Unable to download toolchain matching the requirements ({languageVersion=21, vendor=Eclipse Temurin, implementation=vendor-specific}) from 'https://api.foojay.io/disco/v3.0/ids/4c4f879899012ff0a8b2e2117df03b0e/redirect', due to: 
Unpacked JDK archive does not contain a Java home: /tmp/nix-shell-2-0/tmp.LjhZvKMrxU/.tmp/jdks/OpenJDK21U-jdk_x64_linux_hotspot_2115592472458233801916.tmp).
```
This foojay disco-api thing (found [here](https://github.com/foojayio/discoapi)) seems to be used to install a specific wanted version of openjdk21 automatically (I think specified [here](https://github.com/apple/pkl/blob/49a593f5c976b4efa7ddd3aeab11970c9894809e/buildSrc/src/main/kotlin/BuildInfo.kt#L178-L182)), which isn't something we want, we should probably just build with in-tree `temurin-bin-21` (because they so desperately want to be built by temurin)...

The following patch to your branch makes it work I think:

use-temurin-instead.patch
```patch
From 634671fcbc9201c724f51621376cdd4b465a8bdf Mon Sep 17 00:00:00 2001
From: Tom van Dijk <18gatenmaker6@gmail.com>
Date: Sun, 27 Apr 2025 15:50:46 +0200
Subject: [PATCH] pkl: use temurin-bin-21 instead

---
 pkgs/by-name/pk/pkl/deps.json   |  7 -------
 pkgs/by-name/pk/pkl/package.nix | 10 +++++-----
 2 files changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pk/pkl/deps.json b/pkgs/by-name/pk/pkl/deps.json
index a8c3ae6bdf85..af9adaa00978 100644
--- a/pkgs/by-name/pk/pkl/deps.json
+++ b/pkgs/by-name/pk/pkl/deps.json
@@ -1,13 +1,6 @@
 {
   "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
   "!version": 1,
-  "https://api.foojay.io": {
-    "disco/v3": {
-      "0/distributions": "sha256-Rp8uUFqKgDZZzFuikOVIsHVgg4+U3LLrecTM8E1E8+Q=",
-      "0/ids/73bcfb608d1fde9fb62e462f834a3299/redirect": "sha256-b8sl8/caX/JF3sTr6L1cZD8XmlzQphwI5YqMZZFNL5c=",
-      "0/packages": "sha256-AW0nLYHR4yQcJ9TIw6xdDIMUByoYUo+Vn+1YKMst0ec="
-    }
-  },
   "https://plugins.gradle.org/m2": {
     "com/github/johnrengelman#shadow/8.1.1": {
       "jar": "sha256-CEGXVVWQpTuyG1lQijMwVZ9TbdtEjq/R7GdfVGIDb88=",
diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
index fc7c91474c3c..2605dfc56e7c 100644
--- a/pkgs/by-name/pk/pkl/package.nix
+++ b/pkgs/by-name/pk/pkl/package.nix
@@ -3,12 +3,12 @@
   lib,
   fetchFromGitHub,
   gradle,
-  jdk21,
+  temurin-bin-21,
   kotlin,
   nix-update-script,
 }:
 let
-  jdk = jdk21;
+  jdk = temurin-bin-21;
   gradleOverlay = gradle.override { java = jdk; };
   kotlinOverlay = kotlin.override { jre = jdk; };
   commitHash = "8bd738e";
@@ -43,8 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-DreleaseBuild=true"
     "-Dorg.gradle.java.home=${jdk}"
     "-DcommitId=${commitHash}"
-    "-Dorg.gradle.java.toolchains.autoProvision=false"
-    "-Dorg.gradle.java.toolchains.auto-detect=false"
+    "-Porg.gradle.java.installations.auto-download=false"
+    "-Porg.gradle.java.installations.auto-detect=false"
   ];
 
   JAVA_TOOL_OPTIONS = "-Dfile.encoding=utf-8";
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.updateScript = nix-update-script { };
-  
+
   meta = {
     description = "A configuration as code language with rich validation and tooling.";
     homepage = "https://pkl-lang.org";
-- 
2.49.0


```
Built on `x86_64-linux`.

Note that this triggers a kotlinc and gradle rebuild, but those aren't from source so that cost almost no time. Also I manually removed that `foojay.io` entry, but it might re-appear after an update, so this is just a bodge.
