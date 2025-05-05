From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.virtualenv-clone: use `--replace-fail`
Date: Mon, 05 May 2025 00:10:28 +0000
Message-ID: <404248.patch.9d86a58cc121@nixpkgs.nixlore.dev>
In-Reply-To: <404248@nixpkgs.nixlore.dev>
References: <404248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404248/commits/9d86a58cc121b3023e1240a18744783cb668c4b5
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if one of these fails, things are likely going to go wrong later down the line anyway
---
 .../development/python-modules/virtualenv-clone/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/virtualenv-clone/default.nix b/pkgs/development/python-modules/virtualenv-clone/default.nix
index 056e38a32923..107c0a0f62c7 100644
--- a/pkgs/development/python-modules/virtualenv-clone/default.nix
+++ b/pkgs/development/python-modules/virtualenv-clone/default.nix
@@ -20,11 +20,11 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace tests/__init__.py \
-      --replace "'virtualenv'" "'${virtualenv}/bin/virtualenv'" \
-      --replace "'3.9', '3.10']" "'3.9', '3.10', '3.11', '3.12']" # if the Python version used isn't in this list, tests fail
+      --replace-fail "'virtualenv'" "'${virtualenv}/bin/virtualenv'" \
+      --replace-fail "'3.9', '3.10']" "'3.9', '3.10', '3.11', '3.12']" # if the Python version used isn't in this list, tests fail
 
     substituteInPlace tests/test_virtualenv_sys.py \
-      --replace "'virtualenv'" "'${virtualenv}/bin/virtualenv'"
+      --replace-fail "'virtualenv'" "'${virtualenv}/bin/virtualenv'"
   '';
 
   propagatedBuildInputs = [ virtualenv ];
