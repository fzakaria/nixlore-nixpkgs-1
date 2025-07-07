From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mayavi: mark as broken on python 3.13
Date: Mon, 07 Jul 2025 10:06:29 +0000
Message-ID: <423164.patch.9f28e8e51c42@nixpkgs.nixlore.dev>
In-Reply-To: <423164@nixpkgs.nixlore.dev>
References: <423164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423164/commits/9f28e8e51c4202ef6659f1bf5664865ada151de0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mayavi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mayavi/default.nix b/pkgs/development/python-modules/mayavi/default.nix
index 975e3009a5e0..09fb1b4d0260 100644
--- a/pkgs/development/python-modules/mayavi/default.nix
+++ b/pkgs/development/python-modules/mayavi/default.nix
@@ -62,5 +62,7 @@ buildPythonPackage rec {
     license = licenses.bsdOriginal;
     maintainers = with maintainers; [ ];
     mainProgram = "mayavi2";
+    # segfault
+    broken = pythonAtLeast "3.13";
   };
 }
