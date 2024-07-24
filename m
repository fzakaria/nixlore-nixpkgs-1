From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] charmcraft: add setuptools to dependencies
Date: Wed, 24 Jul 2024 14:33:58 +0000
Message-ID: <329667.patch.2e5a44fb24da@nixpkgs.nixlore.dev>
In-Reply-To: <329667@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667/commits/2e5a44fb24dadb84d4d9079f16743addaf75ba09
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/charmcraft/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ch/charmcraft/package.nix b/pkgs/by-name/ch/charmcraft/package.nix
index 2b0fa27da1b7..78f48f85a7c4 100644
--- a/pkgs/by-name/ch/charmcraft/package.nix
+++ b/pkgs/by-name/ch/charmcraft/package.nix
@@ -45,6 +45,7 @@ python.pkgs.buildPythonApplication rec {
     substituteInPlace setup.py \
       --replace-fail 'version=determine_version()' 'version="${version}"'
 
+    # TODO remove setuptools from dependencies once this is removed
     substituteInPlace charmcraft/env.py \
       --replace-fail "distutils.util" "setuptools.dist"
   '';
@@ -64,6 +65,7 @@ python.pkgs.buildPythonApplication rec {
     requests
     requests-toolbelt
     requests-unixsocket
+    setuptools # see substituteInPlace above
     snap-helpers
     tabulate
     urllib3
