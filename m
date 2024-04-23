From: "annalee" <167609412+ghostofannalee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcxxrt: add static lib to output
Date: Tue, 23 Apr 2024 09:51:30 +0000
Message-ID: <306238.patch.a8f4ac76d14e@nixpkgs.nixlore.dev>
In-Reply-To: <306238@nixpkgs.nixlore.dev>
References: <306238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306238/commits/a8f4ac76d14e414234b7a78377992c37a69a2cd3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcxxrt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libcxxrt/default.nix b/pkgs/development/libraries/libcxxrt/default.nix
index c18e699eaf86..19925ee23030 100644
--- a/pkgs/development/libraries/libcxxrt/default.nix
+++ b/pkgs/development/libraries/libcxxrt/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation {
     mkdir -p $out/include $out/lib
     cp ../src/cxxabi.h $out/include
     cp lib/libcxxrt${stdenv.hostPlatform.extensions.library} $out/lib
+    cp lib/libcxxrt.a $out/lib
   '';
 
   passthru = {
