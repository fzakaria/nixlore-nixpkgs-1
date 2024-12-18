From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-local: 3.2.1 -> 3.3.0
Date: Wed, 18 Dec 2024 18:12:47 +0000
Message-ID: <366244.patch.69cb4982d9f3@nixpkgs.nixlore.dev>
In-Reply-To: <366244@nixpkgs.nixlore.dev>
References: <366244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366244/commits/69cb4982d9f30f42603ce650bdb3d6520d744ea2
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/local.nix | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/local.nix b/pkgs/applications/audio/mopidy/local.nix
index b76a3abbbb19..eb9852e4980e 100644
--- a/pkgs/applications/audio/mopidy/local.nix
+++ b/pkgs/applications/audio/mopidy/local.nix
@@ -2,28 +2,21 @@
   lib,
   mopidy,
   python3Packages,
-  fetchPypi,
+  fetchurl,
   fetchpatch,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "Mopidy-Local";
-  version = "3.2.1";
+  version = "3.3.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "18w39mxpv8p17whd6zfw5653d21q138f8xd6ili6ks2g2dbm25i9";
+  # We can't use fetchPypi here because the name of the file does not match the
+  # name of the package.
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/02/c5/d099a05df7d6b0687071aa7d2d7a3499802b3b4b641531cd46ec8e6e7035/mopidy_local-3.3.0.tar.gz";
+    sha256 = "cba6ed6c693952255a9f5efcc7b77d8eae4e4e728c6ee9621efd1a471b992b7a";
   };
 
-  patches = [
-    # Fix tests with newer Mopidy versions >=3.4.0 -- mopidy/mopidy-local#69
-    (fetchpatch {
-      name = "update-tests-for-mopidy-3.4.0.patch";
-      url = "https://github.com/mopidy/mopidy-local/commit/f2c198f8eb253f62100afc58f652e73a76d5a090.patch";
-      hash = "sha256-jrlZc/pd00S5q9nOfV1OXu+uP/SvH+Xbi7U52aZajj4=";
-    })
-  ];
-
   propagatedBuildInputs = [
     mopidy
     python3Packages.uritools
