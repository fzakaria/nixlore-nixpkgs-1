From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mmengine: remove failing numpy.compat import
Date: Tue, 24 Jun 2025 15:58:00 +0000
Message-ID: <419607.patch.ef31a2ba5fca@nixpkgs.nixlore.dev>
In-Reply-To: <419607@nixpkgs.nixlore.dev>
References: <419607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419607/commits/ef31a2ba5fca12f70178fcbe737263f01fdc02ce
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mmengine/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mmengine/default.nix b/pkgs/development/python-modules/mmengine/default.nix
index ecedb608e878..3de90cbfd427 100644
--- a/pkgs/development/python-modules/mmengine/default.nix
+++ b/pkgs/development/python-modules/mmengine/default.nix
@@ -52,6 +52,11 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace tests/test_config/test_lazy.py \
+      --replace-fail "import numpy.compat" ""
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
