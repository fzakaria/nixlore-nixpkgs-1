From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cosmic-greeter: use libcosmicAppHook
Date: Tue, 18 Mar 2025 22:05:44 +0000
Message-ID: <391093.patch.b458df04ff43@nixpkgs.nixlore.dev>
In-Reply-To: <391093@nixpkgs.nixlore.dev>
References: <391093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391093/commits/b458df04ff439a84725766ba743356ec37a96d1e
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-greeter/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
index dd2c7cbb6952..a5635371d5a9 100644
--- a/pkgs/by-name/co/cosmic-greeter/package.nix
+++ b/pkgs/by-name/co/cosmic-greeter/package.nix
@@ -3,15 +3,13 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
+  libcosmicAppHook,
   cmake,
-  coreutils,
   just,
   libinput,
-  libxkbcommon,
   linux-pam,
-  pkg-config,
   udev,
-  wayland,
+  coreutils,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -34,15 +32,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
     cmake
     just
-    pkg-config
+    libcosmicAppHook
   ];
 
   buildInputs = [
     libinput
-    libxkbcommon
     linux-pam
     udev
-    wayland
   ];
 
   dontUseJustBuild = true;
