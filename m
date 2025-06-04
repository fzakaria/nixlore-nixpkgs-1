From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiften: add Python 3.12 for 2to3
Date: Wed, 04 Jun 2025 08:54:22 +0000
Message-ID: <413846.patch.9632e9fe58b5@nixpkgs.nixlore.dev>
In-Reply-To: <413846@nixpkgs.nixlore.dev>
References: <413846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413846/commits/9632e9fe58b5e2d925eba63d93184bcee2a323c7
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2to3 was removed in Python 3.13.

https://github.com/NixOS/nixpkgs/issues/413845
---
 pkgs/by-name/sw/swiften/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sw/swiften/package.nix b/pkgs/by-name/sw/swiften/package.nix
index a79747c0d86e..dc9dc93e167a 100644
--- a/pkgs/by-name/sw/swiften/package.nix
+++ b/pkgs/by-name/sw/swiften/package.nix
@@ -8,6 +8,7 @@
   zlib,
   fetchurl,
   fetchpatch,
+  python312,
   openssl,
   # pin Boost 1.86 due to use of boost/asio/io_service.hpp
   boost186,
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    python312 # 2to3
     scons
   ];
 
