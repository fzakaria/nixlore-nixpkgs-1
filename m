From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmj2: init at 2.5.2-unstable-2023-06-27
Date: Tue, 21 Nov 2023 17:48:49 +0000
Message-ID: <265991.c1821385152@nixpkgs.nixlore.dev>
In-Reply-To: <265991@nixpkgs.nixlore.dev>
References: <265991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265991#issuecomment-1821385152
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you didn't test your changes :p by changing the version you broke it when you are copying the jar file.
Other stuff:
- No `runHook` in `installPhase`
- You didn't set `meta.maintainers`, please add yourself as a maintainer and then set that field
- Did you really test this package on all platforms ? Otherwise just specify the platform on which you tested in `meta.platforms`

Here's a patch to make it work and with `runHook`s:
```
diff --git a/pkgs/by-name/mm/mmj2/package.nix b/pkgs/by-name/mm/mmj2/package.nix
index f851baa33d94..65f60af716fd 100644
--- a/pkgs/by-name/mm/mmj2/package.nix
+++ b/pkgs/by-name/mm/mmj2/package.nix
@@ -1,11 +1,13 @@
 { lib, maven, fetchFromGitHub, jre, makeWrapper }:
 
-maven.buildMavenPackage {
+let
+  lastVersion = "2.5.2";
+in maven.buildMavenPackage {
   pname = "mmj2";
 
   # The latest stable version is from 2017 and doesn't include the mmj2jar/mmj2
   # wrapper script, so use the unstable one for now
-  version = "2.5.2-unstable-2023-06-27";
+  version = "${lastVersion}-unstable-2023-06-27";
 
   src = fetchFromGitHub {
     owner = "digama0";
@@ -20,13 +22,17 @@ maven.buildMavenPackage {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
+
     local jar=$out/share/$pname/$pname.jar
     local bin=$out/bin/$pname
-    install -Dm644 target/$pname-$version-SNAPSHOT-jar-with-dependencies.jar $jar
+    install -Dm644 target/$pname-${lastVersion}-SNAPSHOT-jar-with-dependencies.jar $jar
     install -Dm744 mmj2jar/$pname $bin
     wrapProgram $bin \
       --set MMJ2_JAR $jar \
       --set JAVA ${jre}/bin/java
+
+    runHook postInstall
   '';
 
   meta = with lib; {

```
