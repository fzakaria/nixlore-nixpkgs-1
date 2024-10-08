From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] saunafs: create link for mount.saunafs
Date: Tue, 08 Oct 2024 20:09:18 +0000
Message-ID: <347337.patch.b44c8b4c5f1c@nixpkgs.nixlore.dev>
In-Reply-To: <347337@nixpkgs.nixlore.dev>
References: <347337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347337/commits/b44c8b4c5f1cd7ac74bc90f2cf8ff2624513e9db
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for mount -t saunafs to work
---
 pkgs/by-name/sa/saunafs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sa/saunafs/package.nix b/pkgs/by-name/sa/saunafs/package.nix
index 587df043f050..f92db67558f4 100644
--- a/pkgs/by-name/sa/saunafs/package.nix
+++ b/pkgs/by-name/sa/saunafs/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
     rm $out/lib/*.a
+
+    ln -s $out/bin/sfsmount $out/bin/mount.saunafs
   '';
 
   meta = with lib; {
