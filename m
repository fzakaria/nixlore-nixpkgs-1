From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.gymnasium: add atari optional-dependencies
Date: Thu, 10 Jul 2025 06:49:12 +0000
Message-ID: <423963.patch.3fed5dff1c58@nixpkgs.nixlore.dev>
In-Reply-To: <423963@nixpkgs.nixlore.dev>
References: <423963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423963/commits/3fed5dff1c586196667ab92cbebd06ed4fe0d754
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gymnasium/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/gymnasium/default.nix b/pkgs/development/python-modules/gymnasium/default.nix
index d9088c43d27c..f81312e97e58 100644
--- a/pkgs/development/python-modules/gymnasium/default.nix
+++ b/pkgs/development/python-modules/gymnasium/default.nix
@@ -15,6 +15,10 @@
   pythonOlder,
   importlib-metadata,
 
+  # optional-dependencies
+  # atari
+  ale-py,
+
   # tests
   array-api-compat,
   dill,
@@ -54,6 +58,12 @@ buildPythonPackage rec {
     typing-extensions
   ] ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
 
+  optional-dependencies = {
+    atari = [
+      ale-py
+    ];
+  };
+
   pythonImportsCheck = [ "gymnasium" ];
 
   nativeCheckInputs = [
