From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kore: add updateScript
Date: Fri, 04 Dec 2026 13:07:29 +0000
Message-ID: <597494.patch.b018d17283ba@nixpkgs.nixlore.dev>
In-Reply-To: <597494@nixpkgs.nixlore.dev>
References: <597494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597494/commits/b018d17283ba53562fdf628b2b4dbabc68b260fe
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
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
