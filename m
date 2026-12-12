From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] surelog: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:08:19 +0000
Message-ID: <601300.patch.1b9b4798e22c@nixpkgs.nixlore.dev>
In-Reply-To: <601300@nixpkgs.nixlore.dev>
References: <601300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601300/commits/1b9b4798e22cf5c094ead372acf40c82297cf228
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surelog/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/surelog/package.nix b/pkgs/by-name/su/surelog/package.nix
index 7847262e6cb8..03a836e309da 100644
--- a/pkgs/by-name/su/surelog/package.nix
+++ b/pkgs/by-name/su/surelog/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = false; # we use all dependencies from nix
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -37,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
         orderedmultidict
       ]
     ))
-    gtest
     antlr4
   ];
 
@@ -47,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     capnproto
     antlr4.runtime.cpp
     nlohmann_json
+    gtest
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ gperftools ];
 
