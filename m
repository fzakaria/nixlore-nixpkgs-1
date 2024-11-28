From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost: apply upstream patch for NumPy 2
Date: Thu, 28 Nov 2024 05:39:17 +0000
Message-ID: <359735.patch.1ebfdb5ead63@nixpkgs.nixlore.dev>
In-Reply-To: <359735@nixpkgs.nixlore.dev>
References: <359735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359735/commits/1ebfdb5ead63f194b7f4aaf0917ae519d176786f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/generic.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index eca05e4fcf7a..c59fc3b2a80e 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -161,7 +161,17 @@ stdenv.mkDerivation {
       extraPrefix = "libs/python/";
     })
   ]
-  ++ lib.optional (lib.versionAtLeast version "1.81" && stdenv.cc.isClang) ./fix-clang-target.patch;
+  ++ lib.optional (lib.versionAtLeast version "1.81" && stdenv.cc.isClang) ./fix-clang-target.patch
+  ++ lib.optional (lib.versionAtLeast version "1.86") [
+    # Backport fix for NumPy 2 support.
+    (fetchpatch {
+      name = "boost-numpy-2-compatibility.patch";
+      url = "https://github.com/boostorg/python/commit/0474de0f6cc9c6e7230aeb7164af2f7e4ccf74bf.patch";
+      stripLen = 1;
+      extraPrefix = "libs/python/";
+      hash = "sha256-0IHK55JSujYcwEVOuLkwOa/iPEkdAKQlwVWR42p/X2U=";
+    })
+  ];
 
   meta = with lib; {
     homepage = "http://boost.org/";
@@ -173,6 +183,10 @@ stdenv.mkDerivation {
     # a very cryptic error message.
     badPlatforms = [ lib.systems.inspect.patterns.isMips64n32 ];
     maintainers = with maintainers; [ hjones2199 ];
+    broken =
+      enableNumpy
+      && lib.versionOlder version "1.86"
+      && lib.versionAtLeast python.pkgs.numpy.version "2";
   };
 
   passthru = {
