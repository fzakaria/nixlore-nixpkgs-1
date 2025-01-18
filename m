From: "cy" <cy@cy7.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] lact: add autoAddDriverRunpath to fix libnvidia-ml.so errors
Date: Sat, 18 Jan 2025 10:36:55 +0000
Message-ID: <374771.patch.46255513648d@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771/commits/46255513648d00f8cd14b8fcf359744088555d3f
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lact/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 8c8bb9aac804..2d4870513bfd 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -14,6 +14,7 @@
   nix-update-script,
   hwdata,
   fuse3,
+  autoAddDriverRunpath,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage rec {
     pkg-config
     wrapGAppsHook4
     rustPlatform.bindgenHook
+    autoAddDriverRunpath
   ];
 
   buildInputs = [
