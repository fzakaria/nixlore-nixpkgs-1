From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.aiolifx-themes: remoive stale postPatch section
Date: Sun, 26 Nov 2023 15:58:35 +0000
Message-ID: <270178.patch.fcbd335763a9@nixpkgs.nixlore.dev>
In-Reply-To: <270178@nixpkgs.nixlore.dev>
References: <270178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270178/commits/fcbd335763a98bfff039a691c20992827217ed18
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiolifx-themes/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aiolifx-themes/default.nix b/pkgs/development/python-modules/aiolifx-themes/default.nix
index 395918c916e7..aeac811c8f5a 100644
--- a/pkgs/development/python-modules/aiolifx-themes/default.nix
+++ b/pkgs/development/python-modules/aiolifx-themes/default.nix
@@ -13,7 +13,7 @@
 buildPythonPackage rec {
   pname = "aiolifx-themes";
   version = "0.4.10";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
@@ -31,11 +31,6 @@ buildPythonPackage rec {
       --replace "typer = " "# unused: typer = "
   '';
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'aiolifx = "^0.8.6"' 'aiolifx = "*"'
-  '';
-
   nativeBuildInputs = [
     poetry-core
   ];
