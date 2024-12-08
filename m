From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.nbmake: limit tests parallelism
Date: Sun, 08 Dec 2024 15:26:51 +0000
Message-ID: <363255.patch.97efe3261053@nixpkgs.nixlore.dev>
In-Reply-To: <363255@nixpkgs.nixlore.dev>
References: <363255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363255/commits/97efe32610530f74c852fc652f2f8971b324f6f9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbmake/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/nbmake/default.nix b/pkgs/development/python-modules/nbmake/default.nix
index d070f39853cb..46ffe613f695 100644
--- a/pkgs/development/python-modules/nbmake/default.nix
+++ b/pkgs/development/python-modules/nbmake/default.nix
@@ -50,6 +50,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "nbmake" ];
 
+  # tests are prone to race conditions under high parallelism
+  # https://github.com/treebeardtech/nbmake/issues/129
+  pytestFlagsArray = [ "--maxprocesses=4" ];
+
   nativeCheckInputs = [
     pytest-xdist
     pytestCheckHook
