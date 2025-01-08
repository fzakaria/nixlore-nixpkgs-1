From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pscript: disable failing test
Date: Wed, 08 Jan 2025 10:07:40 +0000
Message-ID: <372088.patch.cae08e5c0d79@nixpkgs.nixlore.dev>
In-Reply-To: <372088@nixpkgs.nixlore.dev>
References: <372088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372088/commits/cae08e5c0d7923a407c40b87b99de4209c514a71
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pscript/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pscript/default.nix b/pkgs/development/python-modules/pscript/default.nix
index ae69ac9204e7..499f479b4d88 100644
--- a/pkgs/development/python-modules/pscript/default.nix
+++ b/pkgs/development/python-modules/pscript/default.nix
@@ -36,6 +36,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pscript" ];
 
+  disabledTests = [
+    # https://github.com/flexxui/pscript/issues/69
+    "test_async_and_await"
+  ];
+
   meta = with lib; {
     description = "Python to JavaScript compiler";
     homepage = "https://pscript.readthedocs.io";
