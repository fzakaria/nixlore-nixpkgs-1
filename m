From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] amdvlk: use nix-update-script
Date: Tue, 07 Jan 2025 16:10:21 +0000
Message-ID: <371841.patch.ff86cf8d3f2c@nixpkgs.nixlore.dev>
In-Reply-To: <371841@nixpkgs.nixlore.dev>
References: <371841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371841/commits/ff86cf8d3f2c148f70b1a739bf96f506b1848590
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 2422a31beb3da52ea11337847cd196357cdf997b)
---
 pkgs/by-name/am/amdvlk/package.nix | 27 +++++++++------------------
 1 file changed, 9 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/am/amdvlk/package.nix b/pkgs/by-name/am/amdvlk/package.nix
index f002e8450277..9415fd3d1985 100644
--- a/pkgs/by-name/am/amdvlk/package.nix
+++ b/pkgs/by-name/am/amdvlk/package.nix
@@ -3,7 +3,7 @@
   callPackage,
   lib,
   fetchRepoProject,
-  writeScript,
+  nix-update-script,
   cmake,
   directx-shader-compiler,
   glslang,
@@ -102,23 +102,14 @@ stdenv.mkDerivation (finalAttrs: {
   # Keep the rpath, otherwise vulkaninfo and vkcube segfault
   dontPatchELF = true;
 
-  passthru.updateScript = writeScript "update.sh" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p coreutils curl gnused jq common-updater-scripts
-
-    packagePath="pkgs/by-name/am/amdvlk/package.nix"
-
-    function setHash() {
-      sed -i $packagePath -e 's,sha256 = "[^'"'"'"]*",sha256 = "'"$1"'",'
-    }
-
-    version="$(curl -sL "https://api.github.com/repos/GPUOpen-Drivers/AMDVLK/releases?per_page=1" | jq '.[0].tag_name | split("-") | .[1]' --raw-output)"
-    sed -i $packagePath -e 's/version = "[^'"'"'"]*"/version = "'"$version"'"/'
-
-    setHash "$(nix-instantiate --eval -A lib.fakeSha256 | xargs echo)"
-    hash="$(nix to-base64 $(nix-build -A amdvlk 2>&1 | tail -n3 | grep 'got:' | cut -d: -f2- | xargs echo || true))"
-    setHash "$hash"
-  '';
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--url"
+      "https://github.com/GPUOpen-Drivers/AMDVLK"
+      "--version-regex"
+      "v-(.*)"
+    ];
+  };
 
   passthru.impureTests = {
     amdvlk = callPackage ./test.nix { };
