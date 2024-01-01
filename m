From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Update default.nix
Date: Mon, 01 Jan 2024 04:06:09 +0000
Message-ID: <278003.patch.0af8eaad4448@nixpkgs.nixlore.dev>
In-Reply-To: <278003@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003/commits/0af8eaad4448044a30d390f0e5d0b29634a54534
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysqlite3/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
index 18ae9c11022f..b0c00ab2a8a0 100644
--- a/pkgs/development/python-modules/pysqlite3/default.nix
+++ b/pkgs/development/python-modules/pysqlite3/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage rec {
 
   sqlitesrc = sqlite.src;
 
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace /usr $out
+  '';
+
   preConfigure = ''
     cp $sqlitesrc /build/source/sqlite.tar.gz
     tar xzf sqlite.tar.gz
@@ -39,6 +44,7 @@ buildPythonPackage rec {
 
   setupPyBuildFlags = [
     "build_static"
+    "build_ext"
   ];
 
   postInstall = ''
