From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] python3Packages.pygel: reset locales after checks
Date: Thu, 20 Feb 2025 22:07:25 +0000
Message-ID: <383766.patch.ae063b98c043@nixpkgs.nixlore.dev>
In-Reply-To: <383766@nixpkgs.nixlore.dev>
References: <383766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383766/commits/ae063b98c043d236820a46816bd9f9474fbe832d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygal/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pygal/default.nix b/pkgs/development/python-modules/pygal/default.nix
index 2eef6797cbf5..52265c6ae970 100644
--- a/pkgs/development/python-modules/pygal/default.nix
+++ b/pkgs/development/python-modules/pygal/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   pythonOlder,
+  stdenv,
 
   # build-system
   setuptools,
@@ -55,6 +56,10 @@ buildPythonPackage rec {
     export LANG=en_US.UTF-8
   '';
 
+  postCheck = ''
+    export LANG=${if stdenv.isDarwin then "en_US.UTF-8" else "C.UTF-8"}
+  '';
+
   meta = with lib; {
     description = "Module for dynamic SVG charting";
     homepage = "http://www.pygal.org";
