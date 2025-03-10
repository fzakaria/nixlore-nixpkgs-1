From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] parmetis: 4.0.3 -> 4.0.3-unstalbe-2023-3-26
Date: Mon, 10 Mar 2025 14:29:30 +0000
Message-ID: <388704.patch.6744f6378217@nixpkgs.nixlore.dev>
In-Reply-To: <388704@nixpkgs.nixlore.dev>
References: <388704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388704/commits/6744f63782175039c63db09cd72e36568410f412
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fix build on aarch64-darwin platform
---
 pkgs/by-name/pa/parmetis/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
index 9da1c8b9d175..1757dd4559af 100644
--- a/pkgs/by-name/pa/parmetis/package.nix
+++ b/pkgs/by-name/pa/parmetis/package.nix
@@ -11,14 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "parmetis";
-  version = "4.0.3";
+  version = "4.0.3-unstable-2023-03-26";
 
   src = fetchFromGitHub {
     owner = "KarypisLab";
     repo = "ParMETIS";
-    # this commit decoupled the build of parmetis from metis/gklib
-    rev = "978c43a1e7351f937705de70dd14535487d006bc";
-    hash = "sha256-4A5TNBlAlmRKYcWZhWOynDxq//0KWl4rI1GeRYSaMjw=";
+    rev = "8ee6a372ca703836f593e3c450ca903f04be14df";
+    hash = "sha256-L9SLyr7XuBUniMH3JtaBrUHIGzVTF5pr014xovQf2cI=";
   };
 
   nativeBuildInputs = [ cmake ];
