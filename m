From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpx-animator: init at 1.8.2
Date: Tue, 03 Jun 2025 02:18:18 +0000
Message-ID: <409600.r2890375935@nixpkgs.nixlore.dev>
In-Reply-To: <409600@nixpkgs.nixlore.dev>
References: <409600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409600#pullrequestreview-2890375935
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

### Review 1 for pr 409600
- Remove erroneous self-reference to `gpx-animator`
- Remove unused `runtimeShell`
- Replace `makeWrapper` with `makeBinaryWrapper` for darwin.
- Remove let bindings → Put `gradle` inside derivation attrset.
- Remove extra spacing between code and comment.
- Remove "afaik" from comment.
- Remove unneeded buildscript commands/Use `install` instead of `cp`
- Add `nix-update-script` support.
- Add `meta.longDescription` and `meta.changelog` to derivation.
- Split diff on maintainers file to separate previous commit:

> "maintainers: add markasoftware"
```patch
diff --git a/pkgs/by-name/gp/gpx-animator/package.nix b/pkgs/by-name/gp/gpx-animator/package.nix
index 2fbc0be47ca6..8e6ecafd5aeb 100644
--- a/pkgs/by-name/gp/gpx-animator/package.nix
+++ b/pkgs/by-name/gp/gpx-animator/package.nix
@@ -2,24 +2,20 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gpx-animator,
   gradle_8,
   jdk17,
-  runtimeShell,
-  makeWrapper,
+  makeBinaryWrapper,
+  nix-update-script,
 }:
-
-let
-  jdk = jdk17;
-  gradle = gradle_8.override { java = jdk; };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpx-animator";
   version = "1.8.2";

+  gradle = gradle_8.override { java = jdk17; };
+
   nativeBuildInputs = [
-    gradle
-    makeWrapper
+    finalAttrs.gradle
+    makeBinaryWrapper
   ];

   src = fetchFromGitHub {
@@ -29,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-U6nrS7utnUCohCzkOdmehtSdu+5d0KJF81mXWc/666A=";
   };

-  mitmCache = gradle.fetchDeps {
+  mitmCache = finalAttrs.gradle.fetchDeps {
     inherit (finalAttrs) pname;
     data = ./deps.json;
   };
@@ -40,27 +36,36 @@ stdenv.mkDerivation (finalAttrs: {
   # `version.txt` file and the resulting application will say "UNKNOWN_VERSION" in the titlebar
   # and everywhere else. As a side effect, we don't need doCheck = true either because the
   # assemble task also runs tests.
-
   __darwinAllowLocalNetworking = true;

   # Most other java packages use `jre_minimal` with extra modules rather than the full `jdk` as
-  # the runtime dependency. But gpx-animator uses javax modules that afaik cannot just be added
+  # the runtime dependency. But gpx-animator uses javax modules that cannot just be added
   # as modules in jre_minimal.
   installPhase = ''
     runHook preInstall

-    mkdir -p $out/{bin,share/gpx-animator}
-    cp build/libs/gpx-animator-${finalAttrs.version}-all.jar $out/share/gpx-animator
-    makeWrapper ${jdk}/bin/java $out/bin/gpx-animator \
+    install -Dm644 build/libs/gpx-animator-${finalAttrs.version}-all.jar -t $out/share/gpx-animator/
+    makeWrapper ${jdk17}/bin/java $out/bin/gpx-animator \
       --add-flags "-jar $out/share/gpx-animator/gpx-animator-${finalAttrs.version}-all.jar"
-    chmod a+x $out/bin/gpx-animator

     runHook postInstall
   '';

+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "GPX track to video animator";
+    longDescription = ''
+    GPX Animator generates video from GPX files, it supports:
+
+    - Multiple GPX tracks with mutliple track segments
+    - Skipping idle parts
+    - Configurable color, label, width and time offset per track
+    - Configurable video size, fps and speedup or total video time
+    - Background map from any public TMS server
+    '';
     homepage = "https://gpx-animator.app";
+    changelog = "https://github.com/gpx-animator/gpx-animator/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.markasoftware ];
     mainProgram = "gpx-animator";
```
> hint: Apply this diff with `git apply <diff-file>`
