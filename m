From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npth: 1.7 -> 1.8
Date: Tue, 14 Jan 2025 07:11:45 +0000
Message-ID: <373653.patch.824d063356df@nixpkgs.nixlore.dev>
In-Reply-To: <373653@nixpkgs.nixlore.dev>
References: <373653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373653/commits/824d063356df578d766dc20c322637c013b9ec9b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://dev.gnupg.org/T7387
---
 pkgs/by-name/np/npth/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/np/npth/package.nix b/pkgs/by-name/np/npth/package.nix
index 16e386e72143..d3b6d95cd5ac 100644
--- a/pkgs/by-name/np/npth/package.nix
+++ b/pkgs/by-name/np/npth/package.nix
@@ -2,28 +2,19 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   autoreconfHook,
   pkgsCross,
 }:
 
 stdenv.mkDerivation rec {
   pname = "npth";
-  version = "1.7";
+  version = "1.8";
 
   src = fetchurl {
     url = "mirror://gnupg/npth/npth-${version}.tar.bz2";
-    sha256 = "sha256-hYn1aTe3XOM7KNMS/MvzArO3HsPzlF/eaqp0AnkUrQU=";
+    hash = "sha256-i9JLTyOjBl1uWybpirqc54PqT9eBBpwbNdFJaU6Qyj4=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "musl.patch";
-      url = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=npth.git;a=patch;h=417abd56fd7bf45cd4948414050615cb1ad59134";
-      hash = "sha256-0g2tLFjW1bybNi6oxlW7vPimsQLjmTih4JZSoATjESI=";
-    })
-  ];
-
   nativeBuildInputs = [ autoreconfHook ];
 
   doCheck = true;
