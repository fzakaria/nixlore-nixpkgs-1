From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cockpit-zfs: fix crosscompile
Date: Sat, 12 Dec 2026 16:33:27 +0000
Message-ID: <601421.patch.a40dfc4c4eb7@nixpkgs.nixlore.dev>
In-Reply-To: <601421@nixpkgs.nixlore.dev>
References: <601421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601421/commits/a40dfc4c4eb77d9c70174303584f965afe7a5948
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit-zfs/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cockpit-zfs/package.nix b/pkgs/by-name/co/cockpit-zfs/package.nix
index 36e56f743a09..efca55593ab7 100644
--- a/pkgs/by-name/co/cockpit-zfs/package.nix
+++ b/pkgs/by-name/co/cockpit-zfs/package.nix
@@ -2,6 +2,7 @@
   acl,
   bash,
   bashNonInteractive,
+  buildPackages,
   cockpit,
   coreutils,
   fetchFromGitHub,
@@ -42,8 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   missingHashes = ./missing-hashes.json;
 
-  # Use buildPackages for cross-compilation support
-  offlineCache = yarn-berry.fetchYarnBerryDeps {
+  offlineCache = buildPackages.yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
     hash = "sha256-nm3iHf9Rm5JFKzH0HAvglkQPFIV6Fl1e9WvNdqevTug=";
   };
@@ -56,7 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     jq
     yarn-berry
-    yarn-berry.yarnBerryConfigHook
+    # Install native JS dependencies for the Node.js that runs the build.
+    buildPackages.yarn-berry.yarnBerryConfigHook
   ];
 
   # Shebangs of the zed.d scripts
