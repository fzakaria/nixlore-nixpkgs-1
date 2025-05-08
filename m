From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kid3: use cmakeBool for WITH_MP4V2 build flag instead of string
Date: Thu, 08 May 2025 06:39:35 +0000
Message-ID: <405139.patch.6181ed5dec60@nixpkgs.nixlore.dev>
In-Reply-To: <405139@nixpkgs.nixlore.dev>
References: <405139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405139/commits/6181ed5dec602c83f3db78be84974896c850a4ce
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/by-name/ki/kid3/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kid3/package.nix b/pkgs/by-name/ki/kid3/package.nix
index 16dd16b8af28..f19d9f75b03d 100644
--- a/pkgs/by-name/ki/kid3/package.nix
+++ b/pkgs/by-name/ki/kid3/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeFeature "WITH_APPS" apps)
-    (lib.cmakeFeature "WITH_MP4V2" "ON")
+    (lib.cmakeBool "WITH_MP4V2" true)
   ];
 
   env = {
