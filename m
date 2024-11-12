From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mblaze: 1.2 -> 1.3
Date: Tue, 12 Nov 2024 13:11:05 +0000
Message-ID: <355421.patch.68df2d438941@nixpkgs.nixlore.dev>
In-Reply-To: <355421@nixpkgs.nixlore.dev>
References: <355421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355421/commits/68df2d4389417c291814fd8df0ba7fca65bdb4a7
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mblaze/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mb/mblaze/package.nix b/pkgs/by-name/mb/mblaze/package.nix
index c648587ffe26..23ceb437a823 100644
--- a/pkgs/by-name/mb/mblaze/package.nix
+++ b/pkgs/by-name/mb/mblaze/package.nix
@@ -1,10 +1,10 @@
-{ coreutils, fetchFromGitHub, fetchpatch, file, gawk, gnugrep, gnused
+{ coreutils, fetchFromGitHub, file, gawk, gnugrep, gnused
 , installShellFiles, lib, libiconv, makeWrapper, stdenv, ruby
 }:
 
 stdenv.mkDerivation rec {
   pname = "mblaze";
-  version = "1.2";
+  version = "1.3";
 
   nativeBuildInputs = [ installShellFiles makeWrapper ];
   buildInputs = [ libiconv ruby ];
@@ -13,17 +13,9 @@ stdenv.mkDerivation rec {
     owner = "leahneukirchen";
     repo = "mblaze";
     rev = "v${version}";
-    sha256 = "sha256-LCyw3xGsYjsbExueRHVRqoJYluji9MmZq5zGclvSSDk=";
+    sha256 = "sha256-398wiXJ/iG9ZfPGDZc57xH37lft3NpEZuLE0Qhb2GGc=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "LFS64.patch";
-      url = "https://github.com/leahneukirchen/mblaze/commit/1babebc12c3ea8d3395f00c9607e863866c190fc.patch";
-      hash = "sha256-0zTMM9Ay4mo7ATqCQRJPiR7Z53MsMLeup7Fa7lsdWo8=";
-    })
-  ];
-
   makeFlags = [ "PREFIX=$(out)" ];
 
   enableParallelBuilding = true;
