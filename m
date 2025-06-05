From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] liblinphone: 5.2.98 -> 5.3.72
Date: Thu, 05 Jun 2025 22:40:14 +0000
Message-ID: <414360.patch.ef7c6d662bb3@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360/commits/ef7c6d662bb3151266acbd4a13c2a6b2ffbfece8
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/liblinphone/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/liblinphone/package.nix b/pkgs/by-name/li/liblinphone/package.nix
index e3eebef53ba3..41dcd1517b3e 100644
--- a/pkgs/by-name/li/liblinphone/package.nix
+++ b/pkgs/by-name/li/liblinphone/package.nix
@@ -15,27 +15,22 @@
   stdenv,
   xercesc,
   zxing-cpp,
+  zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "liblinphone";
-  version = "5.2.98";
+  version = "5.3.72";
 
   src = fetchFromGitLab {
     domain = "gitlab.linphone.org";
     owner = "public";
     group = "BC";
     repo = "liblinphone";
-    rev = version;
-    hash = "sha256-kQZePMa7MTaSJLEObM8khfSFYLqhlgTcVyKfTPLwKYU=";
+    rev = finalAttrs.version;
+    hash = "sha256-iWfR+UvVCVrHjm6GFjQItAX3Owo7TTfjyVEC2aR38Lg=";
   };
 
-  patches = [
-    # zxing-cpp 2.0+ requires C++ 17
-    # Manual backport as upstream ran formatters in the meantime
-    ./backport-cpp17.patch
-  ];
-
   postPatch = ''
     substituteInPlace src/CMakeLists.txt \
       --replace "jsoncpp_object" "jsoncpp" \
@@ -63,6 +58,7 @@ stdenv.mkDerivation rec {
     sqlite
     xercesc
     zxing-cpp
+    zlib
   ];
 
   nativeBuildInputs = [
@@ -92,4 +88,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [ jluttine ];
   };
-}
+})
