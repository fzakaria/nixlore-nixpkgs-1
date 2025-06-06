From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-continuwuity: add rocksdb to passthru
Date: Fri, 06 Jun 2025 00:49:46 +0000
Message-ID: <414379.patch.7d3da8bf952f@nixpkgs.nixlore.dev>
In-Reply-To: <414379@nixpkgs.nixlore.dev>
References: <414379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414379/commits/7d3da8bf952f19fe25259b7bf4e8e331d4eebd61
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows others to use the same version of rocksdb, e.g., for backup
scripts.

(cherry picked from commit 28e980411dee1da39f1fe499f57afbb1a4b9aff4)
---
 pkgs/by-name/ma/matrix-continuwuity/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
index fe082b6e8517..9e7f86cd936d 100644
--- a/pkgs/by-name/ma/matrix-continuwuity/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity/package.nix
@@ -87,6 +87,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ++ lib.optional enableLiburing "io_uring";
 
   passthru = {
+    rocksdb = rocksdb'; # make used rocksdb version available (e.g., for backup scripts)
     updateScript = nix-update-script { };
     tests =
       {
