From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rlcard: fix build
Date: Wed, 18 Jun 2025 12:23:29 +0000
Message-ID: <417828.patch.2c04edb83faf@nixpkgs.nixlore.dev>
In-Reply-To: <417828@nixpkgs.nixlore.dev>
References: <417828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417828/commits/2c04edb83faf8e6c0beb0ae976b91f34564f66c1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rlcard/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/rlcard/default.nix b/pkgs/development/python-modules/rlcard/default.nix
index bd92e40b5983..860f66d40e05 100644
--- a/pkgs/development/python-modules/rlcard/default.nix
+++ b/pkgs/development/python-modules/rlcard/default.nix
@@ -34,6 +34,16 @@ buildPythonPackage rec {
     })
   ];
 
+  # AttributeError: 'numpy.ndarray' object has no attribute 'tostring'
+  # tobytes() has the exact same behavior as tostring()
+  # https://github.com/datamllab/rlcard/pull/328
+  postPatch = ''
+    substituteInPlace rlcard/agents/cfr_agent.py \
+      --replace-fail \
+        "state['obs'].tostring()" \
+        "state['obs'].tobytes()"
+  '';
+
   build-system = [
     setuptools
     wheel
