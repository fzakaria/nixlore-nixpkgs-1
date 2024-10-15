From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dclib: fix build after libxml2 update
Date: Tue, 15 Oct 2024 16:43:39 +0000
Message-ID: <348825.patch.b036dc5b8e1d@nixpkgs.nixlore.dev>
In-Reply-To: <348825@nixpkgs.nixlore.dev>
References: <348825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348825/commits/b036dc5b8e1ddc0e00d332f4c74444ce18606cf2
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add zlib to buildInputs as libxml2 no longer propagates it
---
 pkgs/development/libraries/dclib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/dclib/default.nix b/pkgs/development/libraries/dclib/default.nix
index 05ea7db2cacc..083e968c11bb 100644
--- a/pkgs/development/libraries/dclib/default.nix
+++ b/pkgs/development/libraries/dclib/default.nix
@@ -1,4 +1,4 @@
-{lib, stdenv, fetchurl, libxml2, openssl, bzip2}:
+{lib, stdenv, fetchurl, libxml2, openssl, bzip2, zlib}:
 
 stdenv.mkDerivation rec {
   pname = "dclib";
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "02jdzm5hqzs1dv2rd596vgpcjaapm55pqqapz5m94l30v4q72rfc";
   };
 
-  buildInputs = [libxml2 openssl bzip2];
+  buildInputs = [libxml2 openssl bzip2 zlib];
 
   meta = with lib; {
     description = "Peer-to-Peer file sharing client";
