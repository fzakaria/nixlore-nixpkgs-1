From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] pocl: cleanup, add changelog
Date: Tue, 17 Oct 2023 22:39:48 +0000
Message-ID: <261736.patch.b9b9fbe5aa19@nixpkgs.nixlore.dev>
In-Reply-To: <261736@nixpkgs.nixlore.dev>
References: <261736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261736/commits/b9b9fbe5aa1967777feeb61ecfa82b648403c135
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocl/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index 9d9aaf24ef08..18d2c7c3a078 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -40,7 +40,7 @@ in stdenv.mkDerivation (finalAttrs: {
     owner = "pocl";
     repo = "pocl";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-NHR9yrI6Odb/s/OBnEVifdcLEXvwqzAMZWpGViv2cJg=";
+    hash = "sha256-NHR9yrI6Odb/s/OBnEVifdcLEXvwqzAMZWpGViv2cJg=";
   };
 
   cmakeFlags = [
@@ -76,14 +76,15 @@ in stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "A portable open source (MIT-licensed) implementation of the OpenCL standard";
     homepage = "http://portablecl.org";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/pocl/pocl/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       jansol
       xddxdd
     ];
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = lib.platforms.unix;
   };
 })
