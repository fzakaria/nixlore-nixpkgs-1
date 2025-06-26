From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libetonyek: enable strictDeps / parallel building, clean up
Date: Thu, 26 Jun 2025 09:05:04 +0000
Message-ID: <420169.patch.4657acacee1b@nixpkgs.nixlore.dev>
In-Reply-To: <420169@nixpkgs.nixlore.dev>
References: <420169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420169/commits/4657acacee1be4860833e80dee710a20ae0b519a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libetonyek/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libetonyek/package.nix b/pkgs/by-name/li/libetonyek/package.nix
index cc686548267b..d128897c2140 100644
--- a/pkgs/by-name/li/libetonyek/package.nix
+++ b/pkgs/by-name/li/libetonyek/package.nix
@@ -15,14 +15,14 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libetonyek";
   version = "0.1.12";
 
   src = fetchFromGitHub {
     owner = "LibreOffice";
     repo = "libetonyek";
-    rev = "libetonyek-${version}";
+    rev = "libetonyek-${finalAttrs.version}";
     hash = "sha256-dvYbV+7IakgOkGsZ+zaW+qgn/QoD6Jwq/juaE+7iYug=";
   };
 
@@ -45,12 +45,16 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--with-mdds=2.1" ];
 
-  meta = with lib; {
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
+  meta = {
     description = "Library and a set of tools for reading and converting Apple iWork documents (Keynote, Pages and Numbers)";
     homepage = "https://github.com/LibreOffice/libetonyek";
-    changelog = "https://github.com/LibreOffice/libetonyek/blob/${src.rev}/NEWS";
-    license = licenses.mpl20;
+    changelog = "https://github.com/LibreOffice/libetonyek/blob/${finalAttrs.src.rev}/NEWS";
+    license = lib.licenses.mpl20;
     maintainers = [ ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
-}
+})
