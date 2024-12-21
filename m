From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib2geom: Move gtest back to check inputs
Date: Sat, 21 Dec 2024 17:47:42 +0000
Message-ID: <367171.patch.bbbf7fb942b7@nixpkgs.nixlore.dev>
In-Reply-To: <367171@nixpkgs.nixlore.dev>
References: <367171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367171/commits/bbbf7fb942b783a91a7efe62b4732dbb09a9773b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1973e2a627a7614395a336f113cb2a23be7add44 and disables building tests instead.
---
 pkgs/by-name/li/lib2geom/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/lib2geom/package.nix b/pkgs/by-name/li/lib2geom/package.nix
index 58d8863cb30b..9a6c86be98a9 100644
--- a/pkgs/by-name/li/lib2geom/package.nix
+++ b/pkgs/by-name/li/lib2geom/package.nix
@@ -41,11 +41,16 @@ stdenv.mkDerivation (finalAttrs: {
     gsl
     cairo
     double-conversion
+  ];
+
+  nativeCheckInputs = [
     gtest
   ];
 
   cmakeFlags = [
     "-D2GEOM_BUILD_SHARED=ON"
+    # For cross compilation.
+    (lib.cmakeBool "2GEOM_TESTING" finalAttrs.doCheck)
   ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
