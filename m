From: "Pierre-Etienne Meunier" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx: add graphviz to the check inputs make checks pass
Date: Sat, 16 Nov 2024 16:44:32 +0000
Message-ID: <356511.patch.857ed2065bf3@nixpkgs.nixlore.dev>
In-Reply-To: <356511@nixpkgs.nixlore.dev>
References: <356511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356511/commits/857ed2065bf39f7ea4b6379b7642a58c0dca59bf
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many other packages depend on sphinx and are currently broken/not cached.
---
 pkgs/development/python-modules/sphinx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index f39899a2c5b6..3c603c1e6350 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -36,6 +36,7 @@
   html5lib,
   pytestCheckHook,
   pytest-xdist,
+  graphviz
 }:
 
 buildPythonPackage rec {
@@ -93,6 +94,7 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-xdist
     typing-extensions
+    graphviz
   ];
 
   preCheck = ''
