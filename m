From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mmengine: use setuptools._distutils instead of deprecated distutils
Date: Mon, 07 Jul 2025 11:52:13 +0000
Message-ID: <423183.patch.9b92f5b67c7e@nixpkgs.nixlore.dev>
In-Reply-To: <423183@nixpkgs.nixlore.dev>
References: <423183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423183/commits/9b92f5b67c7e1f91faf0f011aa802406b3244f1f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mmengine/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mmengine/default.nix b/pkgs/development/python-modules/mmengine/default.nix
index 816b042cf7bf..da6d56052843 100644
--- a/pkgs/development/python-modules/mmengine/default.nix
+++ b/pkgs/development/python-modules/mmengine/default.nix
@@ -67,6 +67,11 @@ buildPythonPackage rec {
     + ''
       substituteInPlace tests/test_config/test_lazy.py \
         --replace-fail "import numpy.compat" ""
+
+      substituteInPlace mmengine/utils/dl_utils/collect_env.py \
+        --replace-fail \
+          "from distutils" \
+          "from setuptools._distutils"
     '';
 
   build-system = [ setuptools ];
