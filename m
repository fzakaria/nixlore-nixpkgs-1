From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python312Packages.axisregistry: add PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION
Date: Fri, 18 Oct 2024 19:20:42 +0000
Message-ID: <349610.patch.7aa43ea21dcb@nixpkgs.nixlore.dev>
In-Reply-To: <349610@nixpkgs.nixlore.dev>
References: <349610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349610/commits/7aa43ea21dcb40ec9f29f499e57de2c827f47f85
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/axisregistry/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/axisregistry/default.nix b/pkgs/development/python-modules/axisregistry/default.nix
index f4760c620076..e0379c127e6c 100644
--- a/pkgs/development/python-modules/axisregistry/default.nix
+++ b/pkgs/development/python-modules/axisregistry/default.nix
@@ -5,8 +5,8 @@
   fonttools,
   protobuf,
   pytestCheckHook,
-  setuptools-scm,
   pythonOlder,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
@@ -27,6 +27,8 @@ buildPythonPackage rec {
   # in the closure of fontbakery. It seems to be compatible enough.
   pythonRelaxDeps = [ "protobuf" ];
 
+  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+
   build-system = [ setuptools-scm ];
 
   dependencies = [
