From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.fastavro: replace python-snappy with cramjam
Date: Fri, 06 Sep 2024 02:52:04 +0000
Message-ID: <339959.patch.cb1b6ee0051b@nixpkgs.nixlore.dev>
In-Reply-To: <339959@nixpkgs.nixlore.dev>
References: <339959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339959/commits/cb1b6ee0051b1d27136b41620937a6e10306c672
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastavro/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fastavro/default.nix b/pkgs/development/python-modules/fastavro/default.nix
index 95e39762a11a..16ede5ab211e 100644
--- a/pkgs/development/python-modules/fastavro/default.nix
+++ b/pkgs/development/python-modules/fastavro/default.nix
@@ -9,7 +9,7 @@
   pandas,
   pytestCheckHook,
   python-dateutil,
-  python-snappy,
+  cramjam,
   pythonOlder,
   setuptools,
   zlib-ng,
@@ -41,11 +41,11 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     codecs = [
+      cramjam
       lz4
-      python-snappy
       zstandard
     ];
-    snappy = [ python-snappy ];
+    snappy = [ cramjam ];
     zstandard = [ zstandard ];
     lz4 = [ lz4 ];
   };
