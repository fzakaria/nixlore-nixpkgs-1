From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] python3Packages.tf-keras: fix dependencies
Date: Wed, 31 Jul 2024 00:43:46 +0000
Message-ID: <331179.patch.88d7df02d4e0@nixpkgs.nixlore.dev>
In-Reply-To: <331179@nixpkgs.nixlore.dev>
References: <331179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331179/commits/88d7df02d4e0fe47bb5e34fedaf57458bd9a4ded
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tf-keras/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tf-keras/default.nix b/pkgs/development/python-modules/tf-keras/default.nix
index da7d2d6d869c..a2f8581ff29e 100644
--- a/pkgs/development/python-modules/tf-keras/default.nix
+++ b/pkgs/development/python-modules/tf-keras/default.nix
@@ -23,8 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-21OJHxrJgZfCrM7ZjNyowGuoJVZVpst+uV7UlnYRgoA=";
   };
 
-  nativeBuildInputs = [
-  ];
+  postPatch = ''
+    # Remove dependencies
+    substituteInPlace setup.py \
+      --replace-fail "install_requires=install_requires," ""
+  '';
 
   pythonRelaxDeps = [
     "tensorflow"
