From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] python312Packages.spdx: use pyproject=true
Date: Wed, 24 Jul 2024 14:34:00 +0000
Message-ID: <329667.patch.7106b2bf4a0c@nixpkgs.nixlore.dev>
In-Reply-To: <329667@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667/commits/7106b2bf4a0ccd11cfbe3dec3b2a065d527125e1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spdx/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/spdx/default.nix b/pkgs/development/python-modules/spdx/default.nix
index 0f8b434c2b74..a99ee507936b 100644
--- a/pkgs/development/python-modules/spdx/default.nix
+++ b/pkgs/development/python-modules/spdx/default.nix
@@ -3,11 +3,13 @@
   fetchFromGitHub,
   buildPythonPackage,
   nix-update-script,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "spdx";
   version = "2.5";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bbqsrc";
@@ -16,8 +18,13 @@ buildPythonPackage rec {
     hash = "sha256-lfTgAX4Wl01xrvLA12ZUqjah7ZiLafMAU+yNNdVkRk0=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "spdx" ];
 
+  # upstream has no tests
+  doCheck = false;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
