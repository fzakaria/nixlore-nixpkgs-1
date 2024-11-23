From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools-odoo: fix
Date: Sat, 23 Nov 2024 18:30:08 +0000
Message-ID: <358532.patch.abc202043d6b@nixpkgs.nixlore.dev>
In-Reply-To: <358532@nixpkgs.nixlore.dev>
References: <358532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358532/commits/abc202043d6b43c929bf513c51f7bec371429f6f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2659e6a0a935ff57e77623dc957a5d5070affa08)
---
 pkgs/development/python-modules/setuptools-odoo/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/setuptools-odoo/default.nix b/pkgs/development/python-modules/setuptools-odoo/default.nix
index 6e2a3556013f..9f59ac71afce 100644
--- a/pkgs/development/python-modules/setuptools-odoo/default.nix
+++ b/pkgs/development/python-modules/setuptools-odoo/default.nix
@@ -5,6 +5,7 @@
   git,
   pytestCheckHook,
   pythonOlder,
+  distutils,
   setuptools-scm,
   writeScript,
 }:
@@ -23,6 +24,8 @@ buildPythonPackage rec {
     hash = "sha256-38YlkDH/PuJ1yvQ43OYmdnRd1SGJULv6fC/+fitLDJ8=";
   };
 
+  nativeBuildInputs = [ distutils ];
+
   propagatedBuildInputs = [ setuptools-scm ];
 
   # HACK https://github.com/NixOS/nixpkgs/pull/229460
