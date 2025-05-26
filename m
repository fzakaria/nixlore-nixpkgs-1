From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools: 80.7.1 -> 80.9.0
Date: Mon, 26 May 2025 16:33:49 +0000
Message-ID: <411162.patch.b4c55f4172ee@nixpkgs.nixlore.dev>
In-Reply-To: <411162@nixpkgs.nixlore.dev>
References: <411162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411162/commits/b4c55f4172ee1df54cba8ef4b44e9e7914c232e4
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://setuptools.pypa.io/en/stable/history.html#v80-9-0

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/python-modules/setuptools/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 6590a4d126d7..41240b49f4e5 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -9,25 +9,20 @@
 
 buildPythonPackage rec {
   pname = "setuptools";
-  version = "80.7.1";
+  version = "80.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "setuptools";
     tag = "v${version}";
-    hash = "sha256-lOGvJoVwFxASI7e5fJkeS7iGOIPklGRYmmMfclqn0H4=";
+    hash = "sha256-wueVQsV0ja/iPFRK7OKV27FQ7hYKF8cP3WH5wJeIXnI=";
   };
 
   patches = [
     ./tag-date.patch
   ];
 
-  # Drop dependency on coherent.license, which in turn requires coherent.build
-  postPatch = ''
-    sed -i "/coherent.licensed/d" pyproject.toml
-  '';
-
   preBuild = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
     export SETUPTOOLS_INSTALL_WINDOWS_SPECIFIC_FILES=0
   '';
