From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.scrapy-deltafetch: mark broken
Date: Sun, 23 Feb 2025 04:42:28 +0000
Message-ID: <384438.patch.1121a35416de@nixpkgs.nixlore.dev>
In-Reply-To: <384438@nixpkgs.nixlore.dev>
References: <384438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384438/commits/1121a35416de44ae22d7bec9fa2e50fa9d162da6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scrapy-deltafetch/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/scrapy-deltafetch/default.nix b/pkgs/development/python-modules/scrapy-deltafetch/default.nix
index fa2c1ab63c40..88658dfa2d77 100644
--- a/pkgs/development/python-modules/scrapy-deltafetch/default.nix
+++ b/pkgs/development/python-modules/scrapy-deltafetch/default.nix
@@ -25,6 +25,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "scrapy_deltafetch" ];
 
   meta = {
+    # https://github.com/scrapy-plugins/scrapy-deltafetch/pull/50
+    broken = lib.versionAtLeast scrapy.version "2.12";
     description = "Scrapy spider middleware to ignore requests to pages containing items seen in previous crawls";
     homepage = "https://github.com/scrapy-plugins/scrapy-deltafetch";
     license = lib.licenses.bsd3;
