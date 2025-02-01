From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] av1an: mark broken on x86_64-darwin
Date: Sat, 01 Feb 2025 13:03:17 +0000
Message-ID: <378541.patch.4347ef8d28a2@nixpkgs.nixlore.dev>
In-Reply-To: <378541@nixpkgs.nixlore.dev>
References: <378541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378541/commits/4347ef8d28a29a9221bcae937714b1d54ac0c442
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60fac9e4eaa31b000a045489348baaec33bce684)
---
 pkgs/by-name/av/av1an-unwrapped/package.nix | 3 +++
 pkgs/by-name/av/av1an/package.nix           | 1 +
 2 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/av/av1an-unwrapped/package.nix b/pkgs/by-name/av/av1an-unwrapped/package.nix
index e7ed15a35725..7defc170f9f3 100644
--- a/pkgs/by-name/av/av1an-unwrapped/package.nix
+++ b/pkgs/by-name/av/av1an-unwrapped/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
@@ -60,5 +61,7 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "av1an";
+    # symbol index out of range file '/private/tmp/nix-build-av1an-unwrapped-0.4.4.drv-0/rustcz0anL2/librav1e-ca440893f9248a14.rlib' for architecture x86_64
+    broken = stdenv.hostPlatform.system == "x86_64-darwin";
   };
 }
diff --git a/pkgs/by-name/av/av1an/package.nix b/pkgs/by-name/av/av1an/package.nix
index 7f7418f793d3..2756da4fbd09 100644
--- a/pkgs/by-name/av/av1an/package.nix
+++ b/pkgs/by-name/av/av1an/package.nix
@@ -81,6 +81,7 @@ symlinkJoin {
       license
       maintainers
       mainProgram
+      broken
       ;
   };
 }
