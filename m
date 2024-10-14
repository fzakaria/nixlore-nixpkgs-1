From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] saunafs: create link for mount.saunafs
Date: Mon, 14 Oct 2024 14:00:05 +0000
Message-ID: <348537.patch.42b13f8c8ae8@nixpkgs.nixlore.dev>
In-Reply-To: <348537@nixpkgs.nixlore.dev>
References: <348537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348537/commits/42b13f8c8ae844cf3642e59f9af71b2f36a26684
X-GitHub-Login: yuanwang-wf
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
