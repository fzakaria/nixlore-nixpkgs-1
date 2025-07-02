From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lact: 0.7.4 -> 0.8.0
Date: Wed, 02 Jul 2025 12:02:50 +0000
Message-ID: <421768.patch.893596745b56@nixpkgs.nixlore.dev>
In-Reply-To: <421768@nixpkgs.nixlore.dev>
References: <421768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421768/commits/893596745b56c7b7a2ee1060ced6cfaa2afef2b4
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commits: https://github.com/ilya-zlobintsev/LACT/compare/v0.7.4...v0.8.0
release notes: https://github.com/ilya-zlobintsev/LACT/releases/tag/v0.8.0
---
 pkgs/by-name/la/lact/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 77a26fa4073f..9025e5247f61 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -18,21 +18,22 @@
   hwdata,
   fuse3,
   autoAddDriverRunpath,
+  fetchpatch,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lact";
-  version = "0.7.4";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "ilya-zlobintsev";
     repo = "LACT";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zOvFWl78INlpCcEHiB3qZdxPNHXfUeKxfHyrO+wVNN0=";
+    hash = "sha256-HsDVz9Wd1WoGWIB4Cs/GsvC7RDyHAeXfFGXZDWEmo/c=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-10FdXUpLL+8xN818toShccgB5NfpzrOLfEeDAX5oMFw=";
+  cargoHash = "sha256-fgF7gOXxB9sQqA5H1hw6A0Fb5tTBPySAbSxVhcKVhcM=";
 
   nativeBuildInputs = [
     pkg-config
@@ -68,14 +69,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ]
   );
 
+  patches = [
+    (fetchpatch {
+      name = "fix-tests::snapshot_everything-due-to-outdated-hwdata-649.patch";
+      url = "https://github.com/ilya-zlobintsev/LACT/commit/c9a59e48a36d590d7522c22bd15a8f9208bef0ee.patch";
+      hash = "sha256-Ehq8vRosqyqpRPeabkdpBHBF6ONqSJHOeq3AXw8PXPU=";
+    })
+  ];
+
   postPatch = ''
-    substituteInPlace lact-daemon/src/server/system.rs \
-      --replace-fail 'Command::new("uname")' 'Command::new("${coreutils}/bin/uname")'
-    substituteInPlace lact-daemon/src/server/profiles.rs \
+    substituteInPlace lact-daemon/src/system.rs \
       --replace-fail 'Command::new("uname")' 'Command::new("${coreutils}/bin/uname")'
 
     substituteInPlace lact-daemon/src/server/handler.rs \
-      --replace-fail 'Command::new("journalctl")' 'Command::new("${systemdMinimal}/bin/journalctl")'
+      --replace-fail 'run_command("journalctl",'  'run_command("${systemdMinimal}/bin/journalctl",'
 
     substituteInPlace lact-daemon/src/server/vulkan.rs \
       --replace-fail 'Command::new("vulkaninfo")' 'Command::new("${vulkan-tools}/bin/vulkaninfo")'
