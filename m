From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.qcodes-contrib-drivers: fix build with NumPy v2
Date: Wed, 12 Feb 2025 02:44:09 +0000
Message-ID: <381336.patch.ccfb408ec21b@nixpkgs.nixlore.dev>
In-Reply-To: <381336@nixpkgs.nixlore.dev>
References: <381336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381336/commits/ccfb408ec21b1b71178947a4542c059c1c63dffa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qcodes-contrib-drivers/default.nix    | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
index ce0328f6f2e0..9f4bd2cf0de6 100644
--- a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
+++ b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  fetchpatch2,
   setuptools,
   versioningit,
   cffi,
@@ -29,6 +30,14 @@ buildPythonPackage rec {
     sha256 = "sha256-/W5oC5iqYifMR3/s7aSQ2yTJNmkemkc0KVxIU0Es3zY=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "numpy-v2-compat.patch";
+      url = "https://github.com/QCoDeS/Qcodes_contrib_drivers/commit/fc792779dbc0b023bdccfe8877dac192d75a88db.patch?full_index=1";
+      hash = "sha256-G+/IVG9a4mOFudpqEpI+Q/+WwF6lm2nRKjODCdzWHe0=";
+    })
+  ];
+
   build-system = [
     setuptools
     versioningit
