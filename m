From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sigstore-protobuf-specs: 0.3.2 -> 0.3.5
Date: Sat, 11 Jan 2025 09:29:42 +0000
Message-ID: <372881.patch.ac54f764ebcb@nixpkgs.nixlore.dev>
In-Reply-To: <372881@nixpkgs.nixlore.dev>
References: <372881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372881/commits/ac54f764ebcb3f820f9e9fcb7f058938f75de8eb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sigstore-protobuf-specs/default.nix            | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix b/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix
index 043b47e24310..a16733e4c966 100644
--- a/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix
+++ b/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix
@@ -5,11 +5,12 @@
   fetchPypi,
   buildPythonPackage,
   betterproto,
+  pydantic,
 }:
 
 buildPythonPackage rec {
   pname = "sigstore-protobuf-specs";
-  version = "0.3.2";
+  version = "0.3.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -17,12 +18,17 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "sigstore_protobuf_specs";
     inherit version;
-    hash = "sha256-yuBBtAUCYAuKYz9DwldpXQIiqU76HlEQp+x62njDnZk=";
+    hash = "sha256-yl0XAXrefexbuaABweDkXa5G+L2lk+j6sG6mjurBzpw=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  pythonRelaxDeps = [ "betterproto" ];
 
-  propagatedBuildInputs = [ betterproto ];
+  build-system = [ flit-core ];
+
+  dependencies = [
+    betterproto
+    pydantic
+  ];
 
   # Module has no tests
   doCheck = false;
