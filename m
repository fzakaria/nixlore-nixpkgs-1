From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eztrace: 1.1-11 -> 2.1.1
Date: Sun, 23 Mar 2025 16:00:47 +0000
Message-ID: <392428.patch.1524708bffbb@nixpkgs.nixlore.dev>
In-Reply-To: <392428@nixpkgs.nixlore.dev>
References: <392428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392428/commits/1524708bffbba2bcdf8d1ce09c8e978bb89cf67f
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://gitlab.com/eztrace/eztrace/-/blob/2.1.1/ChangeLog
https://gitlab.com/eztrace/eztrace/-/compare/2.1...2.1.1
---
 pkgs/by-name/ez/eztrace/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ez/eztrace/package.nix b/pkgs/by-name/ez/eztrace/package.nix
index 8a5b3dbeb91c..637d8c3b9f34 100644
--- a/pkgs/by-name/ez/eztrace/package.nix
+++ b/pkgs/by-name/ez/eztrace/package.nix
@@ -6,34 +6,34 @@
   libelf,
   libiberty,
   zlib,
-  # Once https://gitlab.com/eztrace/eztrace/-/issues/41
-  # is released we can switch to latest binutils.
-  libbfd_2_38,
-  libopcodes_2_38,
-  autoreconfHook,
+  otf2,
+  libbfd,
+  libopcodes,
+  cmake,
 }:
 
 stdenv.mkDerivation rec {
   pname = "EZTrace";
-  version = "1.1-11";
+  version = "2.1.1";
 
   src = fetchFromGitLab {
     owner = "eztrace";
     repo = "eztrace";
-    rev = "eztrace-${version}";
-    hash = "sha256-A6HMr4ib5Ka1lTbbTQOdq3kIdCoN/CwAKRdXdv9wpfU=";
+    tag = version;
+    hash = "sha256-ccW4YjEf++tkdIJLze2x8B/SWbBBXnYt8UV9OH8+KGU=";
   };
 
   nativeBuildInputs = [
     gfortran
-    autoreconfHook
+    cmake
   ];
   buildInputs = [
     libelf
     libiberty
     zlib
-    libbfd_2_38
-    libopcodes_2_38
+    otf2
+    libbfd
+    libopcodes
   ];
 
   meta = with lib; {
