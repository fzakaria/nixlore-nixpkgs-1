From: "Conroy Cheers" <conroy@corncheese.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libogg: build shared library
Date: Fri, 08 Nov 2024 04:20:10 +0000
Message-ID: <354394.patch.f10658f55ae1@nixpkgs.nixlore.dev>
In-Reply-To: <354394@nixpkgs.nixlore.dev>
References: <354394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354394/commits/f10658f55ae1330210187b09cf064c1744fbc60c
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libogg/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libogg/default.nix b/pkgs/development/libraries/libogg/default.nix
index ae104d5f8df3..4bc20c9f54b5 100644
--- a/pkgs/development/libraries/libogg/default.nix
+++ b/pkgs/development/libraries/libogg/default.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
+  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" true) ];
+
   meta = {
     description = "Media container library to manipulate Ogg files";
     longDescription = ''
