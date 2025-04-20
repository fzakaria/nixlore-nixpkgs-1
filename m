From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shipwright: 8.0.6 -> 9.0.2, update darwin dependencies and use applyPatches, include git build details, fix dev builds
Date: Sun, 20 Apr 2025 07:53:23 +0000
Message-ID: <395867.c2817048806@nixpkgs.nixlore.dev>
In-Reply-To: <395867@nixpkgs.nixlore.dev>
References: <395867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395867#issuecomment-2817048806
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qubitnano Was playing around with this and noticed this wouldn't work for dev builds (non-tagged commits) so I went ahead and fixed it, here's the patch. With this you should be able to override the source to be the latest `develop` commit for example.

Tested against the current develop commit HarbourMasters/Shipwright@52a3058926c0f28f5cc077f0b6e89ee5728eb672 on both Linux and macOS.

### Changes
- Fallback to empty string for `GIT_COMMIT_TAG` (this is the behavior of the CMake as well).
https://github.com/HarbourMasters/Shipwright/blob/1b6dc13491460462f3a04e56b8fe1a28ada5d2a3/CMakeLists.txt#L68-L70
- Grab `--port-ver` from the CMake cache instead of passing `finalAttrs.version`. For tagged releases that works fine but the game expects the `--port-ver` to match the CMake project version even for dev builds so failing to do this will result in the game failing to boot since it thinks there's a version mismatch between the executable and the OTR in the derivation.

```diff
diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix
index 91bc93f90f6b..baba8dab5f9c 100644
--- a/pkgs/by-name/sh/shipwright/package.nix
+++ b/pkgs/by-name/sh/shipwright/package.nix
@@ -124,7 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
       cd $out
       git branch --show-current > GIT_BRANCH
       git rev-parse --short=7 HEAD > GIT_COMMIT_HASH
-      git describe --tags --abbrev=0 --exact-match HEAD > GIT_COMMIT_TAG
+      (git describe --tags --abbrev=0 --exact-match HEAD 2>/dev/null || echo "") > GIT_COMMIT_TAG
       rm -rf .git
     '';
   };
@@ -213,10 +213,11 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postBuild = ''
+    port_ver=$(grep CMAKE_PROJECT_VERSION: "$PWD/CMakeCache.txt" | cut -d= -f2)
     cp ${gamecontrollerdb}/gamecontrollerdb.txt gamecontrollerdb.txt
     mv ../libultraship/src/graphic/Fast3D/shaders ../soh/assets/custom
     pushd ../OTRExporter
-    python3 ./extract_assets.py -z ../build/ZAPD/ZAPD.out --norom --xml-root ../soh/assets/xml --custom-assets-path ../soh/assets/custom --custom-otr-file soh.otr --port-ver ${finalAttrs.version}
+    python3 ./extract_assets.py -z ../build/ZAPD/ZAPD.out --norom --xml-root ../soh/assets/xml --custom-assets-path ../soh/assets/custom --custom-otr-file soh.otr --port-ver $port_ver
     popd
   '';
 

```
