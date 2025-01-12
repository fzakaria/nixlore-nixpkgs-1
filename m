From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.fuse: fix cross build, cleanup
Date: Sun, 12 Jan 2025 14:32:26 +0000
Message-ID: <373202.patch.2d6c5e4976e9@nixpkgs.nixlore.dev>
In-Reply-To: <373202@nixpkgs.nixlore.dev>
References: <373202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373202/commits/2d6c5e4976e9796a6c122c79d2d3e24064366c25
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fuse-python/default.nix          | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fuse-python/default.nix b/pkgs/development/python-modules/fuse-python/default.nix
index 35eab496d91b..59b6ec451d4f 100644
--- a/pkgs/development/python-modules/fuse-python/default.nix
+++ b/pkgs/development/python-modules/fuse-python/default.nix
@@ -4,22 +4,31 @@
   buildPythonPackage,
   fetchPypi,
   pkg-config,
+  setuptools,
   fuse,
 }:
 
 buildPythonPackage rec {
   pname = "fuse-python";
   version = "1.0.7";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-MhiAY2UkCM1HKuu2+S0135LIu0IAk3H4yJJ7s35r3Rs=";
   };
 
-  buildInputs = [ fuse ];
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'pkg-config' "${stdenv.cc.targetPrefix}pkg-config"
+  '';
+
   nativeBuildInputs = [ pkg-config ];
 
+  build-system = [ setuptools ];
+
+  buildInputs = [ fuse ];
+
   # no tests implemented
   doCheck = false;
 
