From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re2: fix test timeouts
Date: Thu, 10 Apr 2025 16:48:09 +0000
Message-ID: <397734.patch.a5154988dae9@nixpkgs.nixlore.dev>
In-Reply-To: <397734@nixpkgs.nixlore.dev>
References: <397734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397734/commits/a5154988dae95371b90575a7e8a791f106557bd9
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default timeout value is too low for slow builders.
---
 pkgs/by-name/re/re2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/re2/package.nix b/pkgs/by-name/re/re2/package.nix
index 278d63702ed2..8781413e48ba 100644
--- a/pkgs/by-name/re/re2/package.nix
+++ b/pkgs/by-name/re/re2/package.nix
@@ -44,7 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [ abseil-cpp ] ++ lib.optionals (!stdenv.hostPlatform.isStatic) [ icu ];
 
   cmakeFlags =
-    [ (lib.cmakeBool "RE2_BUILD_TESTING" true) ]
+    [
+      (lib.cmakeBool "RE2_BUILD_TESTING" true)
+      (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--timeout;999999")
+    ]
     ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
       (lib.cmakeBool "RE2_USE_ICU" true)
       (lib.cmakeBool "BUILD_SHARED_LIBS" true)
