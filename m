From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] vyper: drop useless pytest-runner
Date: Sun, 21 Jul 2024 14:20:14 +0000
Message-ID: <328922.patch.8b5f6df8605a@nixpkgs.nixlore.dev>
In-Reply-To: <328922@nixpkgs.nixlore.dev>
References: <328922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328922/commits/8b5f6df8605afbe903dfa0e776bb19076f6e1fa6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vyper/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
index 56899b6acba4..89973eb524ee 100644
--- a/pkgs/development/compilers/vyper/default.nix
+++ b/pkgs/development/compilers/vyper/default.nix
@@ -7,7 +7,6 @@
 , importlib-metadata
 , packaging
 , pycryptodome
-, pytest-runner
 , pythonOlder
 , recommonmark
 , setuptools-scm
@@ -41,7 +40,8 @@ buildPythonPackage rec {
   postPatch = ''
     # pythonRelaxDeps doesn't work
     substituteInPlace setup.py \
-      --replace "setuptools_scm>=7.1.0,<8.0.0" "setuptools_scm>=7.1.0"
+      --replace-fail "setuptools_scm>=7.1.0,<8.0.0" "setuptools_scm>=7.1.0" \
+      --replace-fail '"pytest-runner",' ""
   '';
 
   nativeBuildInputs = [
@@ -49,7 +49,6 @@ buildPythonPackage rec {
     # ever since https://github.com/vyperlang/vyper/pull/2816
     git
 
-    pytest-runner
     setuptools-scm
   ];
 
