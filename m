From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python27Packages.pip: drop nativeCheckInputs
Date: Tue, 24 Sep 2024 17:43:05 +0000
Message-ID: <344257.patch.c0c634273e09@nixpkgs.nixlore.dev>
In-Reply-To: <344257@nixpkgs.nixlore.dev>
References: <344257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344257/commits/c0c634273e091cb97294133165d789689a031968
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python2-modules/pip/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python2-modules/pip/default.nix b/pkgs/development/python2-modules/pip/default.nix
index 0e5229c58844..c25f243b326a 100644
--- a/pkgs/development/python2-modules/pip/default.nix
+++ b/pkgs/development/python2-modules/pip/default.nix
@@ -2,11 +2,6 @@
 , buildPythonPackage
 , bootstrapped-pip
 , fetchFromGitHub
-, mock
-, scripttest
-, virtualenv
-, pretend
-, pytest
 }:
 
 buildPythonPackage rec {
@@ -28,7 +23,6 @@ buildPythonPackage rec {
   # to force it a little.
   pipInstallFlags = [ "--ignore-installed" ];
 
-  nativeCheckInputs = [ mock scripttest virtualenv pretend pytest ];
   # Pip wants pytest, but tests are not distributed
   doCheck = false;
 
