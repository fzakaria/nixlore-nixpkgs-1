From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.litemapy: 0.7.2b0 -> 0.10.0b0
Date: Mon, 24 Mar 2025 01:45:58 +0000
Message-ID: <392583.patch.8b63126c0be5@nixpkgs.nixlore.dev>
In-Reply-To: <392583@nixpkgs.nixlore.dev>
References: <392583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392583/commits/8b63126c0be5a7be5bdbda8844ba03516f902168
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SmylerMC/litemapy/blob/master/CHANGELOG.md#0100b0

add dependency typing-indicators to litemapy
---
 .../python-modules/litemapy/default.nix          | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/litemapy/default.nix b/pkgs/development/python-modules/litemapy/default.nix
index 38a234321e07..02e321182f05 100644
--- a/pkgs/development/python-modules/litemapy/default.nix
+++ b/pkgs/development/python-modules/litemapy/default.nix
@@ -2,22 +2,30 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  # build-system
+  setuptools,
+  # dependencies
   nbtlib,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "litemapy";
-  version = "0.7.2b0";
-  format = "setuptools";
+  version = "0.10.0b0";
+  pyproject = true;
+  build-system = [ setuptools ];
 
   src = fetchFromGitHub {
     owner = "SmylerMC";
     repo = "litemapy";
     rev = "v${version}";
-    hash = "sha256-VfEo/JLeU17bEkvc8oZYfq19RsHl6QvKv0sGZYQjYhE=";
+    hash = "sha256-mGRnrFfrg0VD9pXs0WOuiP6QnYyu0Jbv/bqCWtkOie0=";
   };
 
-  propagatedBuildInputs = [ nbtlib ];
+  propagatedBuildInputs = [
+    nbtlib
+    typing-extensions
+  ];
 
   pythonImportsCheck = [ "litemapy" ];
 
