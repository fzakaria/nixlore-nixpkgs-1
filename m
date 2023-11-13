From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.nose: disable for Python 3.11+
Date: Mon, 13 Nov 2023 03:39:32 +0000
Message-ID: <267135.patch.60fd0ba4b0ec@nixpkgs.nixlore.dev>
In-Reply-To: <267135@nixpkgs.nixlore.dev>
References: <267135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267135/commits/60fd0ba4b0ec77431c57a7e364f01fd78afc777d
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nose/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nose/default.nix b/pkgs/development/python-modules/nose/default.nix
index 981d5dc03729..773e6ec11a33 100644
--- a/pkgs/development/python-modules/nose/default.nix
+++ b/pkgs/development/python-modules/nose/default.nix
@@ -5,13 +5,17 @@
 , isPyPy
 , python
 , coverage
-, buildPackages
+, pythonAtLeast
 }:
 
 buildPythonPackage rec {
   version = "1.3.7";
   pname = "nose";
 
+  # The getargspec() function has been removed from inspect module in 3.11.
+  # See https://github.com/nose-devs/nose/blob/7c26ad1e6b7d308cafa328ad34736d34028c122a/nose/plugins/manager.py#L108.
+  disabled = pythonAtLeast "3.11";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "f1bffef9cbc82628f6e7d7b40d7e255aefaa1adb6a1b1d26c69a8b79e6208a98";
