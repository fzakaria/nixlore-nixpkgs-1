From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] libwacom: use lib.mesonOption
Date: Mon, 12 Aug 2024 20:02:08 +0000
Message-ID: <334218.patch.dbdbd72fc67f@nixpkgs.nixlore.dev>
In-Reply-To: <334218@nixpkgs.nixlore.dev>
References: <334218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334218/commits/dbdbd72fc67facb72fe0e028c1bec23d5c6a2105
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwacom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
index 54a0ca4d8f0f..e8bf5c74f71d 100644
--- a/pkgs/by-name/li/libwacom/package.nix
+++ b/pkgs/by-name/li/libwacom/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     (lib.mesonEnable "tests" finalAttrs.doCheck)
-    "--sysconfdir=/etc"
+    (lib.mesonOption "sysconfdir" "/etc")
   ];
 
   # Tests are in the `tests` pass-through derivation because one of them is flaky, frequently causing build failures.
