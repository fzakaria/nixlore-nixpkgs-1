From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python312Packages.myst-parser: fix build with pygments 2.19
Date: Mon, 27 Jan 2025 09:03:27 +0000
Message-ID: <377253.patch.6c357686f6fa@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/6c357686f6fa687221bdc8a9869baafe6d1d3b78
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/myst-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/myst-parser/default.nix b/pkgs/development/python-modules/myst-parser/default.nix
index d7b19b36a329..681a73f05723 100644
--- a/pkgs/development/python-modules/myst-parser/default.nix
+++ b/pkgs/development/python-modules/myst-parser/default.nix
@@ -64,9 +64,9 @@ buildPythonPackage rec {
 
   disabledTests = [
     # sphinx 7.4 compat
-    "test_gettext"
-    "test_gettext_additional_targets"
     "test_amsmath"
+    # pygments 2.19 compat
+    "test_includes"
   ];
 
   pythonImportsCheck = [ "myst_parser" ];
