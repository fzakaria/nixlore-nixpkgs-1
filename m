From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kore: add updateScript
Date: Sat, 12 Dec 2026 18:49:53 +0000
Message-ID: <601468.patch.aaa3f057b24a@nixpkgs.nixlore.dev>
In-Reply-To: <601468@nixpkgs.nixlore.dev>
References: <601468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601468/commits/aaa3f057b24ac922db12c0c5911fe99a15a39c14
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit b018d17283ba53562fdf628b2b4dbabc68b260fe)
---
 pkgs/by-name/ko/kore/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ko/kore/package.nix b/pkgs/by-name/ko/kore/package.nix
index 667a7dd73922..602ad1c12a35 100644
--- a/pkgs/by-name/ko/kore/package.nix
+++ b/pkgs/by-name/ko/kore/package.nix
@@ -6,6 +6,7 @@
   curl,
   libpq,
   yajl,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -55,6 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^(\\d+\\.\\d+\\.\\d+)$" ];
+  };
+
   meta = {
     # last successful hydra build on darwin was in 2025
     broken = stdenv.hostPlatform.isDarwin;
