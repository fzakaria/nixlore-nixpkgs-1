From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/71] python3Packages.chainer: fixup
Date: Tue, 23 Apr 2024 03:55:11 +0000
Message-ID: <306172.patch.3d91912b072a@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/3d91912b072af55b8b6a6582f14d10245e8959ec
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chainer/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/chainer/default.nix b/pkgs/development/python-modules/chainer/default.nix
index 0ca1a2343941..e991ca82f3fa 100644
--- a/pkgs/development/python-modules/chainer/default.nix
+++ b/pkgs/development/python-modules/chainer/default.nix
@@ -10,6 +10,7 @@
   numpy,
   protobuf,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   six,
   typing-extensions,
@@ -20,7 +21,8 @@ buildPythonPackage rec {
   version = "7.8.1.post1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  # Uses NumPy's distutils, which are removed in Python 3.12.
+  disabled = pythonOlder "3.7" || pythonAtLeast "3.12";
 
   src = fetchFromGitHub {
     owner = "chainer";
@@ -58,6 +60,9 @@ buildPythonPackage rec {
     "ideep"
   ];
 
+  # The checks require access to the GPU.
+  doCheck = config.cudaSupport;
+
   pythonImportsCheck = [ "chainer" ];
 
   meta = with lib; {
