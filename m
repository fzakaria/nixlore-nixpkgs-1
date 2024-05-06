From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python311Packages.lightning-utilities: mark as broken for python3.12
Date: Mon, 06 May 2024 12:35:22 +0000
Message-ID: <309553.patch.8429b7d6c081@nixpkgs.nixlore.dev>
In-Reply-To: <309553@nixpkgs.nixlore.dev>
References: <309553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309553/commits/8429b7d6c081cb6eee572ccb5d733256d39fc59c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lightning-utilities/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/lightning-utilities/default.nix b/pkgs/development/python-modules/lightning-utilities/default.nix
index 7287e13e7e78..7dba0a125f57 100644
--- a/pkgs/development/python-modules/lightning-utilities/default.nix
+++ b/pkgs/development/python-modules/lightning-utilities/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, pythonAtLeast
 
 # build
 , setuptools
@@ -74,5 +75,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Lightning-AI/utilities";
     license = licenses.asl20;
     maintainers = with maintainers; [ GaetanLepage ];
+    broken = pythonAtLeast "3.12";
   };
 }
