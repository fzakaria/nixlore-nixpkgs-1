From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] libwacom: remove ambiguous with statement
Date: Mon, 12 Aug 2024 20:02:07 +0000
Message-ID: <334218.patch.976209e971d2@nixpkgs.nixlore.dev>
In-Reply-To: <334218@nixpkgs.nixlore.dev>
References: <334218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334218/commits/976209e971d28e70d9cb5d3f5701e835656a4dcd
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now passes nixf-tidy
---
 pkgs/by-name/li/libwacom/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
index e74f1614909e..54a0ca4d8f0f 100644
--- a/pkgs/by-name/li/libwacom/package.nix
+++ b/pkgs/by-name/li/libwacom/package.nix
@@ -69,12 +69,12 @@ stdenv.mkDerivation (finalAttrs: {
     tests = finalAttrs.finalPackage.overrideAttrs { doCheck = true; };
   };
 
-  meta = with lib; {
-    platforms = platforms.linux;
+  meta = {
+    platforms = lib.platforms.linux;
     homepage = "https://linuxwacom.github.io/";
     changelog = "https://github.com/linuxwacom/libwacom/blob/${finalAttrs.src.rev}/NEWS";
     description = "Libraries, configuration, and diagnostic tools for Wacom tablets running under Linux";
-    maintainers = teams.freedesktop.members;
-    license = licenses.hpnd;
+    maintainers = lib.teams.freedesktop.members;
+    license = lib.licenses.hpnd;
   };
 })
