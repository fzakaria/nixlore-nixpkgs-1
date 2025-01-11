From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pugixml: modernize
Date: Sat, 11 Jan 2025 03:48:34 +0000
Message-ID: <372823.patch.fc5f292eef59@nixpkgs.nixlore.dev>
In-Reply-To: <372823@nixpkgs.nixlore.dev>
References: <372823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372823/commits/fc5f292eef5987c67bb6b9abe27b36f23db272c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pugixml/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pu/pugixml/package.nix b/pkgs/by-name/pu/pugixml/package.nix
index 606e0fb988d3..0ef249ec19ea 100644
--- a/pkgs/by-name/pu/pugixml/package.nix
+++ b/pkgs/by-name/pu/pugixml/package.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "zeux";
     repo = "pugixml";
-    rev = "v${version}";
-    sha256 = "sha256-t/57lg32KgKPc7qRGQtO/GOwHRqoj78lllSaE/A8Z9Q=";
+    tag = "v${version}";
+    hash = "sha256-t/57lg32KgKPc7qRGQtO/GOwHRqoj78lllSaE/A8Z9Q=";
   };
 
   outputs = [ "out" ] ++ lib.optionals shared [ "dev" ];
@@ -27,8 +27,8 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DBUILD_TESTS=ON"
-    "-DBUILD_SHARED_LIBS=${if shared then "ON" else "OFF"}"
+    (lib.cmakeBool "BUILD_TESTS" true)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" shared)
   ];
 
   nativeCheckInputs = [ check ];
@@ -38,11 +38,11 @@ stdenv.mkDerivation rec {
     sed -i -e '/PUGIXML_HAS_LONG_LONG/ s/^\/\///' src/pugiconfig.hpp
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Light-weight, simple and fast XML parser for C++ with XPath support";
     homepage = "https://pugixml.org";
-    license = licenses.mit;
-    maintainers = with maintainers; [ pSub ];
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pSub ];
+    platforms = lib.platforms.unix;
   };
 }
