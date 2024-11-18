From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hikari: remove asyncio_default_fixture_loop_scope
Date: Mon, 18 Nov 2024 17:53:02 +0000
Message-ID: <357037.patch.1030ca33a419@nixpkgs.nixlore.dev>
In-Reply-To: <357037@nixpkgs.nixlore.dev>
References: <357037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357037/commits/1030ca33a4190b6adb52a2c0d63c18351f043502
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hikari/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
index 92a26c231d0c..01b44ede8d1a 100644
--- a/pkgs/development/python-modules/hikari/default.nix
+++ b/pkgs/development/python-modules/hikari/default.nix
@@ -35,7 +35,6 @@ buildPythonPackage rec {
     '';
   };
 
-
   propagatedBuildInputs = [
     aiohttp
     attrs
@@ -64,6 +63,8 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace hikari/_about.py \
       --replace-fail "__git_sha1__: typing.Final[str] = \"HEAD\"" "__git_sha1__: typing.Final[str] = \"$(cat $src/COMMIT)\""
+    substituteInPlace pyproject.toml \
+      --replace-fail 'asyncio_default_fixture_loop_scope = "func"' ""
   '';
 
   meta = {
