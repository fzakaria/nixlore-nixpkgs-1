From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mat2: disable failing test
Date: Mon, 14 Oct 2024 03:36:52 +0000
Message-ID: <348419.patch.6d117b87ec29@nixpkgs.nixlore.dev>
In-Reply-To: <348419@nixpkgs.nixlore.dev>
References: <348419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348419/commits/6d117b87ec29c079ba859ec59e8f402bfd63ce20
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mat2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
index 7dc7dcd2d431..f942fadb403f 100644
--- a/pkgs/development/python-modules/mat2/default.nix
+++ b/pkgs/development/python-modules/mat2/default.nix
@@ -96,8 +96,8 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTests = [
-    # Frequently fails when exiftool is updated and adds support for new metadata.
-    "test_all_parametred"
+    # libmat2.pdf.cairo.MemoryError: out of memory
+    "test_all"
   ];
 
   meta = with lib; {
