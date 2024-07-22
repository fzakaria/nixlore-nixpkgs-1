From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pylsp-rope: add missing setuptools build dependency
Date: Mon, 22 Jul 2024 11:46:41 +0000
Message-ID: <329137.patch.07a6fb712dec@nixpkgs.nixlore.dev>
In-Reply-To: <329137@nixpkgs.nixlore.dev>
References: <329137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329137/commits/07a6fb712dec10892c5dc16c2dd76fe22e8b8d10
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylsp-rope/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pylsp-rope/default.nix b/pkgs/development/python-modules/pylsp-rope/default.nix
index 34b4a229e25e..e7af3803e480 100644
--- a/pkgs/development/python-modules/pylsp-rope/default.nix
+++ b/pkgs/development/python-modules/pylsp-rope/default.nix
@@ -4,6 +4,9 @@
   pythonOlder,
   fetchFromGitHub,
 
+  # build-system
+  setuptools,
+
   # dependencies
   rope,
   python-lsp-server,
@@ -26,6 +29,10 @@ buildPythonPackage rec {
     hash = "sha256-Mr+mWRvOXoy7+SosMae80o0V1jBMn1dEoGmaR/BGHrc=";
   };
 
+  build-system =  [
+    setuptools
+  ];
+
   dependencies = [
     rope
     python-lsp-server
