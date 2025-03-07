From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libelfin: unstable-2018-08-25 -> 0.3-unstable-2024-03-11
Date: Fri, 07 Mar 2025 14:59:58 +0000
Message-ID: <387930.patch.ab536e4a3d77@nixpkgs.nixlore.dev>
In-Reply-To: <387930@nixpkgs.nixlore.dev>
References: <387930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387930/commits/ab536e4a3d77a8a82e0890e7e57e96318a86275e
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libelfin/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libelfin/package.nix b/pkgs/by-name/li/libelfin/package.nix
index a76808dede96..82acc58272c8 100644
--- a/pkgs/by-name/li/libelfin/package.nix
+++ b/pkgs/by-name/li/libelfin/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libelfin";
-  version = "unstable-2018-08-25";
+  version = "0.3-unstable-2024-03-11";
 
   src = fetchFromGitHub {
     owner = "aclements";
-    repo = pname;
-    rev = "ac45a094fadba77ad840063fb7aab82571546be0";
-    sha256 = "143x680c6hsy51kngs04ypg4ql3lp498llcwj4lh1v0qp5qvjhyz";
+    repo = "libelfin";
+    rev = "e0172767b79b76373044118ef0272b49b02a0894";
+    hash = "sha256-xb5/DM2XOFM/w71OwRC/sCRqOSQvxVL1SS2zj2+dD/U=";
   };
 
   patches = [
@@ -27,11 +27,11 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/aclements/libelfin/";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     description = "C++11 ELF/DWARF parser";
-    maintainers = [ ];
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
   };
 }
