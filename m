From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.scrapy-deltafetch: disable for Python 3.12 and later
Date: Fri, 03 May 2024 16:26:37 +0000
Message-ID: <308844.patch.ee3796291a02@nixpkgs.nixlore.dev>
In-Reply-To: <308844@nixpkgs.nixlore.dev>
References: <308844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308844/commits/ee3796291a02b135b5ea269bd980324b554287a7
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/scrapy-deltafetch/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scrapy-deltafetch/default.nix b/pkgs/development/python-modules/scrapy-deltafetch/default.nix
index 755b3f02df65..5fe848ff6765 100644
--- a/pkgs/development/python-modules/scrapy-deltafetch/default.nix
+++ b/pkgs/development/python-modules/scrapy-deltafetch/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchPypi, buildPythonPackage, scrapy, bsddb3 }:
+{ lib, fetchPypi, buildPythonPackage, scrapy, bsddb3, pythonAtLeast }:
 
 buildPythonPackage rec {
   pname = "scrapy-deltafetch";
@@ -10,6 +10,9 @@ buildPythonPackage rec {
     sha256 = "13f7968bd0ffae133e2a1dede215e683b8c95285f046260603a5c3e25f2d57b0";
   };
 
+  # unmaintained, dependency on distutils
+  disabled = pythonAtLeast "3.12";
+
   propagatedBuildInputs = [ bsddb3 scrapy ];
 
   # no tests
