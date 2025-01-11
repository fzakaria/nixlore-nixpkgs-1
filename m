From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upcloud-cli: fix updateScript
Date: Sat, 11 Jan 2025 00:51:47 +0000
Message-ID: <372805.patch.65a82385f1cd@nixpkgs.nixlore.dev>
In-Reply-To: <372805@nixpkgs.nixlore.dev>
References: <372805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372805/commits/65a82385f1cd20778ba8f490d9137eea6ae7bb43
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upcloud-cli/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/upcloud-cli/package.nix b/pkgs/by-name/up/upcloud-cli/package.nix
index 05f2c95084f8..19f3c8028463 100644
--- a/pkgs/by-name/up/upcloud-cli/package.nix
+++ b/pkgs/by-name/up/upcloud-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   versionCheckHook,
 }:
 
@@ -35,7 +36,7 @@ buildGoModule rec {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = lib.nix-update-script { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
