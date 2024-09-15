From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcdr: enable parallel building
Date: Sun, 15 Sep 2024 09:29:12 +0000
Message-ID: <342021.patch.8c1b12f8b702@nixpkgs.nixlore.dev>
In-Reply-To: <342021@nixpkgs.nixlore.dev>
References: <342021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342021/commits/8c1b12f8b7025d4cff4eca9e308870ad74c06266
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at -j20.
---
 pkgs/development/libraries/libcdr/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libcdr/default.nix b/pkgs/development/libraries/libcdr/default.nix
index 885413982dad..cf7d7c4e5e2e 100644
--- a/pkgs/development/libraries/libcdr/default.nix
+++ b/pkgs/development/libraries/libcdr/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
 
   CXXFLAGS="--std=gnu++0x"; # For c++11 constants in lcms2.h
 
+  enableParallelBuilding = true;
+
   meta = {
     description = "Library providing ability to interpret and import Corel Draw drawings into various applications";
     homepage = "https://wiki.documentfoundation.org/DLP/Libraries/libcdr";
