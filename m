From: "Oscar Le Dauphin" <oscar.le-dauphin@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steel: fix update script
Date: Sun, 15 Jun 2025 11:47:18 +0000
Message-ID: <416942.patch.5b6dfa92a9b7@nixpkgs.nixlore.dev>
In-Reply-To: <416942@nixpkgs.nixlore.dev>
References: <416942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416942/commits/5b6dfa92a9b7ca0ad937e8cb215ca4bd4fcc6406
X-GitHub-Login: Eldolfin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make it update the cargoHash too
---
 pkgs/by-name/st/steel/package.nix | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
index 2fe3359669a1..56b11cd23d81 100644
--- a/pkgs/by-name/st/steel/package.nix
+++ b/pkgs/by-name/st/steel/package.nix
@@ -11,10 +11,7 @@
   sqlite,
   zlib,
 
-  unstableGitUpdater,
-  writeShellScript,
-  yq,
-
+  nix-update-script,
   includeLSP ? true,
   includeForge ? true,
 }:
@@ -95,20 +92,8 @@ rustPlatform.buildRustPackage {
     STEEL_HOME = "${placeholder "out"}/lib/steel";
   };
 
-  passthru.updateScript = unstableGitUpdater {
-    tagConverter = writeShellScript "steel-tagConverter.sh" ''
-      export PATH="${
-        lib.makeBinPath [
-          curl
-          yq
-        ]
-      }:$PATH"
-
-      version=$(curl -s https://raw.githubusercontent.com/mattwparas/steel/refs/heads/master/Cargo.toml | tomlq -r .workspace.package.version)
-
-      read -r tag
-      test "$tag" = "0" && tag="$version"; echo "$tag"
-    '';
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
   };
 
   meta = {
