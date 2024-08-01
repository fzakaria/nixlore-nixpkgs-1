From: "abalu" <abalu@greenkeypartners.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gbenchmark: Produce shared/static libs according to platform cfg
Date: Thu, 01 Aug 2024 16:54:59 +0000
Message-ID: <331556.patch.4d9b0acdf628@nixpkgs.nixlore.dev>
In-Reply-To: <331556@nixpkgs.nixlore.dev>
References: <331556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331556/commits/4d9b0acdf62896524a61f20370e5d6d557e3fef9
X-GitHub-Login: asishbalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gbenchmark/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/gbenchmark/default.nix b/pkgs/development/libraries/gbenchmark/default.nix
index d8666d92cf3e..3e52d0105de1 100644
--- a/pkgs/development/libraries/gbenchmark/default.nix
+++ b/pkgs/development/libraries/gbenchmark/default.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
   postPatch = ''
     cp -r ${gtest.src} googletest
     chmod -R u+w googletest
