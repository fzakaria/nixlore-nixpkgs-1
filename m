From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.shiboken2: mark broken
Date: Sat, 17 May 2025 12:57:52 +0000
Message-ID: <407939.patch.83febaa04d87@nixpkgs.nixlore.dev>
In-Reply-To: <407939@nixpkgs.nixlore.dev>
References: <407939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407939/commits/83febaa04d87e3aa9dd7eda71ccc3535ccb13ae1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package uses `mkDerivation`+`toPythonModule` in python packages.
This means `disabled` is not an option.

The package already shouldn't work on py 3.12 as per compatibility matrix [1].
While it might be possible to patch this *again*, this poackage is currently a complete mess.

[1] https://wiki.qt.io/Qt_for_Python#Python_compatibility_matrix

(cherry picked from commit 76627c2d5503bc8d10d28d15e7c5cf2950e1406c)
---
 pkgs/development/python-modules/shiboken2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/shiboken2/default.nix b/pkgs/development/python-modules/shiboken2/default.nix
index 764cd41bda94..dfbbae93d6b9 100644
--- a/pkgs/development/python-modules/shiboken2/default.nix
+++ b/pkgs/development/python-modules/shiboken2/default.nix
@@ -64,5 +64,6 @@ stdenv.mkDerivation {
     ];
     homepage = "https://wiki.qt.io/Qt_for_Python";
     maintainers = with maintainers; [ ];
+    broken = python.pythonAtLeast "3.13";
   };
 }
