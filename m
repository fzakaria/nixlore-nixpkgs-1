From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP
Date: Mon, 13 May 2024 21:49:49 +0000
Message-ID: <311478.patch.bd00834df22d@nixpkgs.nixlore.dev>
In-Reply-To: <311478@nixpkgs.nixlore.dev>
References: <311478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311478/commits/bd00834df22d7ab946e775971fe411453997c579
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/documentation/man-pages/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/documentation/man-pages/default.nix b/pkgs/data/documentation/man-pages/default.nix
index deb6a4005f66..688b76d2e589 100644
--- a/pkgs/data/documentation/man-pages/default.nix
+++ b/pkgs/data/documentation/man-pages/default.nix
@@ -1,14 +1,16 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchurl, locale }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "man-pages";
   version = "6.7";
 
   src = fetchurl {
-    url = "mirror://kernel/linux/docs/man-pages/${pname}-${version}.tar.xz";
+    url = "mirror://kernel/linux/docs/man-pages/man-pages-${finalAttrs.version}.tar.xz";
     hash = "sha256-gkA61LwXqtuST2hji3nWkwssvVUVMSSKepaId52077I=";
   };
 
+  nativeBuildInputs = lib.optionals stdenv.isDarwin [ locale ];
+
   makeFlags = [
     # Clobber /usr/bin/env with the one in PATH.
     "SHELL=env"
@@ -28,4 +30,4 @@ stdenv.mkDerivation rec {
     platforms = with platforms; unix;
     priority = 30; # if a package comes with its own man page, prefer it
   };
-}
+})
