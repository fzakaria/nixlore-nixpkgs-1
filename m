From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Update default.nix
Date: Mon, 01 Jan 2024 04:06:08 +0000
Message-ID: <278003.patch.ffe5eb349988@nixpkgs.nixlore.dev>
In-Reply-To: <278003@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003/commits/ffe5eb34998892145669dc40e55a51bb736a505c
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysqlite3/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
index 474c9965ff44..18ae9c11022f 100644
--- a/pkgs/development/python-modules/pysqlite3/default.nix
+++ b/pkgs/development/python-modules/pysqlite3/default.nix
@@ -20,14 +20,12 @@ buildPythonPackage rec {
     hash = "sha256-Ik//afKc7v1iBRGwOZrQbbMsHmdH5FptS9EAldhKRmk=";
   };
 
-  sqlitesrc = fetchurl {
-    url = "https://www.sqlite.org/src/tarball/sqlite.tar.gz";
-    hash = "sha256-jOGugJV9cD88/D3GH+uRJPm5V7LFbZIiubyOV/e4auo=";
-  };
+  sqlitesrc = sqlite.src;
 
   preConfigure = ''
-    tar xzf $sqlitesrc
-    cd sqlite/
+    cp $sqlitesrc /build/source/sqlite.tar.gz
+    tar xzf sqlite.tar.gz
+    cd sqlite-autoconf-3430200
     ./configure
     make sqlite3.c
     cp sqlite3.[ch] ../
