From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root: 6.26.10 -> 6.26.14
Date: Sat, 09 Dec 2023 13:01:34 +0000
Message-ID: <273135.patch.6c4543551fcb@nixpkgs.nixlore.dev>
In-Reply-To: <273135@nixpkgs.nixlore.dev>
References: <273135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273135/commits/6c4543551fcb6f5ef4b9664a93ffbef5a67a63bd
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a not yet disclosed security issue.

https://root.cern/releases/release-62614/
https://root.cern/doc/v626/release-notes.html#release-6.2614
---
 pkgs/applications/science/misc/root/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index 1f8a2d3b8d54..5426e169b092 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -71,7 +71,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "root";
-  version = "6.26.10";
+  version = "6.26.14";
 
   passthru = {
     tests = import ./tests { inherit callPackage; };
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://root.cern.ch/download/root_v${version}.source.tar.gz";
-    hash = "sha256-jla+w5cQQBeqVPnrVU3noaE0R0/gs7sPQ6cPxPq9Yl8=";
+    hash = "sha256-gQRaNaGViQbD6t7NmwESemCH2twZOFr46SrlyE8GzjU=";
   };
 
   nativeBuildInputs = [ makeWrapper cmake pkg-config git ];
