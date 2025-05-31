From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.zstandard: enable tests
Date: Sat, 31 May 2025 15:52:26 +0000
Message-ID: <412698.patch.a1a67c2e071d@nixpkgs.nixlore.dev>
In-Reply-To: <412698@nixpkgs.nixlore.dev>
References: <412698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412698/commits/a1a67c2e071d97b68855f9062992d016046658a7
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zstandard/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/zstandard/default.nix b/pkgs/development/python-modules/zstandard/default.nix
index 1431ef03762f..5fed29b0bd37 100644
--- a/pkgs/development/python-modules/zstandard/default.nix
+++ b/pkgs/development/python-modules/zstandard/default.nix
@@ -6,6 +6,7 @@
   cffi,
   setuptools,
   hypothesis,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -31,7 +32,14 @@ buildPythonPackage rec {
 
   dependencies = lib.optionals isPyPy [ cffi ];
 
-  nativeCheckInputs = [ hypothesis ];
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    rm -r zstandard
+  '';
 
   pythonImportsCheck = [ "zstandard" ];
 
