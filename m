From: "Abdallah" <33910565+body20002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] refactor: use `fetchFromGitHub` instead of `fetchgit`
Date: Fri, 10 Jan 2025 01:15:16 +0000
Message-ID: <372528.patch.94863496d770@nixpkgs.nixlore.dev>
In-Reply-To: <372528@nixpkgs.nixlore.dev>
References: <372528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372528/commits/94863496d77091f89ddf1bf133bbd239b478e5ac
X-GitHub-Login: body20002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xd/xdg-desktop-portal-termfilechooser/package.nix      | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
index aa66fe382ca5..c68627a2cf37 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
@@ -1,6 +1,6 @@
 {
   stdenv,
-  fetchgit,
+  fetchFromGitHub,
   lib,
   xdg-desktop-portal,
   ninja,
@@ -14,8 +14,9 @@ stdenv.mkDerivation {
   pname = "xdg-desktop-portal-termfilechooser";
   version = "0.4.0";
 
-  src = fetchgit {
-    url = "https://github.com/hunkyburrito/xdg-desktop-portal-termfilechooser";
+  src = fetchFromGitHub {
+    owner = "hunkyburrito";
+    repo = "xdg-desktop-portal-termfilechooser";
     rev = "c35af27e323a492cbb3b19bdd135657ae523caef";
     hash = "sha256-9bxhKkk5YFBhR2ylcDzlvt4ltYuF174w00EJK5r3aY0=";
   };
