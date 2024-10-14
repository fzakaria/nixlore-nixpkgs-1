From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.dukpy: Fix webassets_filter test errors
Date: Mon, 14 Oct 2024 20:54:56 +0000
Message-ID: <348621.patch.3a2ef163205a@nixpkgs.nixlore.dev>
In-Reply-To: <348621@nixpkgs.nixlore.dev>
References: <348621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348621/commits/3a2ef163205ac91659b1a626bf9029ca556c5170
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dukpy/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
index 453d68e8534e..7b684658d0f7 100644
--- a/pkgs/development/python-modules/dukpy/default.nix
+++ b/pkgs/development/python-modules/dukpy/default.nix
@@ -21,6 +21,12 @@ buildPythonPackage rec {
     hash = "sha256-8RDMz9SfBoUe7LQ9/atsZlJ/2uwLUb0hZxeYdsUOGpU=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/test_webassets_filter.py \
+      --replace-fail "class PyTestTemp" "class _Temp" \
+      --replace-fail "PyTestTemp" "Temp"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ mutf8 ];
