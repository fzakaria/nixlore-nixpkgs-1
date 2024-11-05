From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] berry: fix darwin build
Date: Tue, 05 Nov 2024 04:57:06 +0000
Message-ID: <353759.patch.12d623b9a897@nixpkgs.nixlore.dev>
In-Reply-To: <353759@nixpkgs.nixlore.dev>
References: <353759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353759/commits/12d623b9a89777dba07ed67579d7ba911dd2f85f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/berry/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/be/berry/package.nix b/pkgs/by-name/be/berry/package.nix
index b2773c0fd0e7..fa12be670cdc 100644
--- a/pkgs/by-name/be/berry/package.nix
+++ b/pkgs/by-name/be/berry/package.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs configure
   '';
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-D_C99_SOURCE";
+
   desktopItems = [
     (makeDesktopItem {
       name = "berry";
