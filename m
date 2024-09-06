From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: 2.12.1 -> 2.13.0
Date: Fri, 06 Sep 2024 08:22:21 +0000
Message-ID: <340022.patch.c9a67838b375@nixpkgs.nixlore.dev>
In-Reply-To: <340022@nixpkgs.nixlore.dev>
References: <340022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340022/commits/c9a67838b375d438dfba83b7194a785c8560e49e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://mail.gnu.org/archive/html/man-db-announce/2024-08/msg00001.html
---
 pkgs/tools/misc/man-db/default.nix                  | 7 +++----
 pkgs/tools/misc/man-db/systemwide-man-db-conf.patch | 4 ++--
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index e88a189854f6..68a394044be7 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -12,23 +12,22 @@
 , pkg-config
 , stdenv
 , zstd
-, autoreconfHook
 }:
 
 stdenv.mkDerivation rec {
   pname = "man-db";
-  version = "2.12.1";
+  version = "2.13.0";
 
   src = fetchurl {
     url = "mirror://savannah/man-db/man-db-${version}.tar.xz";
-    hash = "sha256-3e4kna63jPkrq3lMzQacyLV1mSJl6iDiOeiHFW6IAmU=";
+    hash = "sha256-gvBzn09hqrXrk30jTeOwFOd3tVOKKMvTFDPEWuCa77k=";
   };
 
   outputs = [ "out" "doc" ];
   outputMan = "out"; # users will want `man man` to work
 
   strictDeps = true;
-  nativeBuildInputs = [ autoreconfHook groff makeWrapper pkg-config zstd ];
+  nativeBuildInputs = [ groff makeWrapper pkg-config zstd ];
   buildInputs = [ libpipeline db groff ] # (Yes, 'groff' is both native and build input)
     ++ lib.optional stdenv.isFreeBSD libiconvReal;
   nativeCheckInputs = [ (if stdenv.isFreeBSD then libiconvReal else libiconv) ]; # for 'iconv' binary; make very sure it matches buildinput libiconv
diff --git a/pkgs/tools/misc/man-db/systemwide-man-db-conf.patch b/pkgs/tools/misc/man-db/systemwide-man-db-conf.patch
index 2d4477776bb1..5a842470c598 100644
--- a/pkgs/tools/misc/man-db/systemwide-man-db-conf.patch
+++ b/pkgs/tools/misc/man-db/systemwide-man-db-conf.patch
@@ -27,8 +27,8 @@ index 5441339..0bbf566 100644
 +				       config_filepath);
  			else
  				error (FAIL, 0,
- 				       _("can't open the manpath "
- 					 "configuration file %s"),
+ 				       _ ("can't open the manpath "
+ 				          "configuration file %s"),
 -				       CONFIG_FILE);
 +				       config_filepath);
  		} else {
