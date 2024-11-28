From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] taskwarrior3: put libuuid in buildInputs
Date: Thu, 28 Nov 2024 16:48:25 +0000
Message-ID: <359893.patch.8ef11d09edb8@nixpkgs.nixlore.dev>
In-Reply-To: <359893@nixpkgs.nixlore.dev>
References: <359893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359893/commits/8ef11d09edb82498eb535e59f1ed88ec96d36049
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And use strictDeps = true; to avoid such mistakes in the future.
---
 pkgs/by-name/ta/taskwarrior3/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index ca64d91c0260..8fae12fa1644 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -40,9 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
     export CMAKE_PREFIX_PATH="${corrosion}:$CMAKE_PREFIX_PATH"
   '';
 
+  strictDeps = true;
   nativeBuildInputs = [
     cmake
-    libuuid
     python3
     installShellFiles
     corrosion
@@ -51,6 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
     rustPlatform.cargoSetupHook
   ];
 
+  buildInputs = [
+    libuuid
+  ];
+
   doCheck = true;
   checkTarget = "build_tests";
 
