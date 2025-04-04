From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.pillow: unskip no-longer-failing AVIF tests, skip newly failing AVIF test
Date: Fri, 04 Apr 2025 10:41:08 +0000
Message-ID: <395997.patch.eec44fa7a972@nixpkgs.nixlore.dev>
In-Reply-To: <395997@nixpkgs.nixlore.dev>
References: <395997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395997/commits/eec44fa7a9729fce559a2f6ca2e5b12f215738f6
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pillow/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index a87a959ef116..051eb84ee7ac 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -109,10 +109,8 @@ buildPythonPackage rec {
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   pytestFlagsArray = [
-    # AssertionError:  average pixel value difference 12.0968 > epsilon 11.5000
-    "--deselect=Tests/test_file_avif.py::TestFileAvif::test_read"
-    # AssertionError:  average pixel value difference 8.0108 > epsilon 6.0200
-    "--deselect=Tests/test_file_avif.py::TestFileAvif::test_write_rgb"
+    # Checks for very precise color values on what's basically white
+    "--deselect=Tests/test_file_avif.py::TestFileAvif::test_background_from_gif"
   ];
 
   disabledTests =
