From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.raincloudy: disable on Python 3.12
Date: Sat, 18 May 2024 11:11:42 +0000
Message-ID: <312637.patch.254e223f2dbb@nixpkgs.nixlore.dev>
In-Reply-To: <312637@nixpkgs.nixlore.dev>
References: <312637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312637/commits/254e223f2dbbc76c40893e37075fc307a82cb550
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still uses imp
https://github.com/vanstinator/raincloudy/issues/65
---
 pkgs/development/python-modules/raincloudy/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/raincloudy/default.nix b/pkgs/development/python-modules/raincloudy/default.nix
index 2d97d7945589..5db3430efb3d 100644
--- a/pkgs/development/python-modules/raincloudy/default.nix
+++ b/pkgs/development/python-modules/raincloudy/default.nix
@@ -9,6 +9,7 @@
   pytest-asyncio,
   pytest-aiohttp,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   requests,
   requests-mock,
@@ -22,7 +23,8 @@ buildPythonPackage rec {
   version = "1.2.0";
   pypriject = true;
 
-  disabled = pythonOlder "3.7";
+  # https://github.com/vanstinator/raincloudy/issues/65
+  disabled = pythonOlder "3.7" || pythonAtLeast "3.12";
 
   src = fetchFromGitHub {
     owner = "vanstinator";
