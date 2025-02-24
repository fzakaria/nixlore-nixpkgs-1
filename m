From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensorflow: add distutils to dependencies
Date: Mon, 24 Feb 2025 00:11:19 +0000
Message-ID: <384633.patch.e720e2df5e75@nixpkgs.nixlore.dev>
In-Reply-To: <384633@nixpkgs.nixlore.dev>
References: <384633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384633/commits/e720e2df5e7559e2d361ed57656eba2395ed7346
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without it, importing tensorflow ends up with:

ModuleNotFoundError: No module named 'distutils'
---
 pkgs/development/python-modules/tensorflow/bin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index b1767cb0eb22..79495d4e9ac2 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -72,6 +72,7 @@ buildPythonPackage rec {
     astunparse
     flatbuffers
     typing-extensions
+    distutils
     packaging
     protobuf
     numpy
