From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] keyscope: add passthru.updateScript
Date: Sun, 05 Jan 2025 21:24:43 +0000
Message-ID: <371261.patch.617d6a5f7a0d@nixpkgs.nixlore.dev>
In-Reply-To: <371261@nixpkgs.nixlore.dev>
References: <371261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371261/commits/617d6a5f7a0d74f4ce4176205d017c2a033ac284
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keyscope/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/keyscope/default.nix b/pkgs/tools/security/keyscope/default.nix
index 182f41d0317f..32f9fa842302 100644
--- a/pkgs/tools/security/keyscope/default.nix
+++ b/pkgs/tools/security/keyscope/default.nix
@@ -3,6 +3,7 @@
   DiskArbitration,
   fetchFromGitHub,
   Foundation,
+  gitUpdater,
   IOKit,
   openssl,
   pkg-config,
@@ -45,6 +46,8 @@ rustPlatform.buildRustPackage rec {
   # Test require network access
   doCheck = false;
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     description = "Key and secret workflow (validation, invalidation, etc.) tool";
     homepage = "https://github.com/spectralops/keyscope";
