From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.stone: disable on Python 3.12
Date: Tue, 23 Apr 2024 15:38:08 +0000
Message-ID: <306314.patch.307e453f4fec@nixpkgs.nixlore.dev>
In-Reply-To: <306314@nixpkgs.nixlore.dev>
References: <306314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306314/commits/307e453f4fec8a7e659458d945bc5e39f38f3101
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

distutils removal is pending, https://github.com/dropbox/stone/issues/323
---
 pkgs/development/python-modules/stone/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/stone/default.nix b/pkgs/development/python-modules/stone/default.nix
index 1cc97f19be9e..a2053f60aeeb 100644
--- a/pkgs/development/python-modules/stone/default.nix
+++ b/pkgs/development/python-modules/stone/default.nix
@@ -5,6 +5,7 @@
   mock,
   ply,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   setuptools,
   six,
@@ -15,7 +16,8 @@ buildPythonPackage rec {
   version = "3.3.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  # distutils removal, https://github.com/dropbox/stone/issues/323
+  disabled = pythonOlder "3.7" || pythonAtLeast "3.12";
 
   src = fetchFromGitHub {
     owner = "dropbox";
