From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.jupyter-server: add patches for CVE-2023-39968 & CVE-2023-40170
Date: Wed, 13 Dec 2023 09:03:52 +0000
Message-ID: <273936.patch.5dd177df8670@nixpkgs.nixlore.dev>
In-Reply-To: <273936@nixpkgs.nixlore.dev>
References: <273936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273936/commits/5dd177df8670e5a928b694f46ea8038ba1c8b3d4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter-server/default.nix      | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/jupyter-server/default.nix b/pkgs/development/python-modules/jupyter-server/default.nix
index b8ecde78eda7..4f342553d3b8 100644
--- a/pkgs/development/python-modules/jupyter-server/default.nix
+++ b/pkgs/development/python-modules/jupyter-server/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , buildPythonPackage
+, fetchpatch
 , fetchPypi
 , pythonOlder
 , hatch-jupyter-builder
@@ -45,6 +46,19 @@ buildPythonPackage rec {
     hash= "sha256-jddZkukLfKVWeUoe1cylEmPGl6vG0N9WGvV0qhwKAz8=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-39968.patch";
+      url = "https://github.com/jupyter-server/jupyter_server/commit/290362593b2ffb23c59f8114d76f77875de4b925.patch";
+      hash = "sha256-EhWKTpjPp2iwLWpR4O6oZpf3yJmwe25SEG288wAiOJE=";
+    })
+    (fetchpatch {
+      name = "CVE-2023-40170.patch";
+      url = "https://github.com/jupyter-server/jupyter_server/commit/87a4927272819f0b1cae1afa4c8c86ee2da002fd.patch";
+      hash = "sha256-D+Dk2dQKNrpXMer0Ezo7PlBwRzHmEi7bGZ45+uNChF8=";
+    })
+  ];
+
   nativeBuildInputs = [
     hatch-jupyter-builder
     hatchling
