From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] evtest: remove dependency on libxml
Date: Tue, 07 May 2024 17:20:15 +0000
Message-ID: <309896.patch.5c350a462fac@nixpkgs.nixlore.dev>
In-Reply-To: <309896@nixpkgs.nixlore.dev>
References: <309896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309896/commits/5c350a462fac84c3e907c05c7a0853dd9381ece0
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/evtest/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/evtest/default.nix b/pkgs/applications/misc/evtest/default.nix
index 39f8ea8c0f83..af1baf57d497 100644
--- a/pkgs/applications/misc/evtest/default.nix
+++ b/pkgs/applications/misc/evtest/default.nix
@@ -1,11 +1,10 @@
-{ lib, stdenv, fetchgit, autoreconfHook, pkg-config, libxml2 }:
+{ lib, stdenv, fetchgit, autoreconfHook, pkg-config }:
 
 stdenv.mkDerivation rec {
   pname = "evtest";
   version = "1.35";
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
-  buildInputs = [ libxml2 ];
 
   src = fetchgit {
     url = "git://anongit.freedesktop.org/${pname}";
