From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: 8.10.2 -> 8.12
Date: Mon, 06 Jan 2025 15:23:01 +0000
Message-ID: <356109.c2573336092@nixpkgs.nixlore.dev>
In-Reply-To: <356109@nixpkgs.nixlore.dev>
References: <356109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356109#issuecomment-2573336092
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a fix for cross-building gradle:
```diff
diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 5f34894e8dc3..f61b98e53230 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -41,6 +41,7 @@ rec {
     , runCommand
     , writeText
     , autoPatchelfHook
+    , buildPackages
 
     # The JDK/JRE used for running Gradle.
     , java ? defaultJava
@@ -70,7 +71,6 @@ rec {
       ];
 
       buildInputs = [
-        java
         stdenv.cc.cc
         ncurses5
         ncurses6
@@ -106,6 +106,8 @@ rec {
 
       fixupPhase = let arch = if stdenv.hostPlatform.is64bit then "amd64" else "i386";
       in ''
+        # get the correct jar executable
+        export PATH="${buildPackages.jdk}/bin:$PATH"
         . ${./patching.sh}
 
         nativeVersion="$(extractVersion native-platform $out/lib/gradle/lib/native-platform-*.jar)"
```
You can include it here, or I can open another PR.
