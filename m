From: =?utf-8?q?Boris_Pr=C3=BC=C3=9Fmann?= <docbobo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmpc: enable auto update
Date: Fri, 10 Jan 2025 14:02:24 +0000
Message-ID: <372659.patch.d4074c84c8f6@nixpkgs.nixlore.dev>
In-Reply-To: <372659@nixpkgs.nixlore.dev>
References: <372659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372659/commits/d4074c84c8f64cf43a3d0aa96434a20f86794088
X-GitHub-Login: docbobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmpc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rm/rmpc/package.nix b/pkgs/by-name/rm/rmpc/package.nix
index 25876498160a..59965bc6ef82 100644
--- a/pkgs/by-name/rm/rmpc/package.nix
+++ b/pkgs/by-name/rm/rmpc/package.nix
@@ -5,6 +5,7 @@
   installShellFiles,
   pkg-config,
   cmake,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -37,6 +38,8 @@ rustPlatform.buildRustPackage rec {
       --zsh target/completions/_rmpc
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/mierak/rmpc/releases/tag/${src.rev}";
     description = "TUI music player client for MPD with album art support via kitty image protocol";
@@ -53,6 +56,6 @@ rustPlatform.buildRustPackage rec {
       bloxx12
     ];
     mainProgram = "rmpc";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = with lib.platforms; linux ++ darwin;
   };
 }
