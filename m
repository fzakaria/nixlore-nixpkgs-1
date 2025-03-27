From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-github: add nix to dependencies
Date: Thu, 27 Mar 2025 17:14:42 +0000
Message-ID: <393781.patch.09c539a75c13@nixpkgs.nixlore.dev>
In-Reply-To: <393781@nixpkgs.nixlore.dev>
References: <393781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393781/commits/09c539a75c133cb254cc9b4c71bce875c2f7a3e4
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/nix-prefetch-github/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/nix-prefetch-github/default.nix b/pkgs/development/python-modules/nix-prefetch-github/default.nix
index de23fe6548bd..ee006549aaa0 100644
--- a/pkgs/development/python-modules/nix-prefetch-github/default.nix
+++ b/pkgs/development/python-modules/nix-prefetch-github/default.nix
@@ -10,6 +10,7 @@
   sphinx-argparse,
   parameterized,
   setuptools,
+  nix,
 }:
 
 buildPythonPackage rec {
@@ -30,6 +31,8 @@ buildPythonPackage rec {
     hash = "sha256-eQd/MNlnuzXzgFzvwUMchvHoIvkIrbpGKV7iknO14Cc=";
   };
 
+  dependencies = [ nix ];
+
   nativeBuildInputs = [
     sphinxHook
     sphinx-argparse
