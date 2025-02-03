From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] gemmi: use `addBinToPathHook`
Date: Mon, 03 Feb 2025 21:23:01 +0000
Message-ID: <379187.patch.f0ad956733c4@nixpkgs.nixlore.dev>
In-Reply-To: <379187@nixpkgs.nixlore.dev>
References: <379187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379187/commits/f0ad956733c49080da0d1ad33198aab6f0842c49
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemmi/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ge/gemmi/package.nix b/pkgs/by-name/ge/gemmi/package.nix
index 4082147ec513..17e4cebd94eb 100644
--- a/pkgs/by-name/ge/gemmi/package.nix
+++ b/pkgs/by-name/ge/gemmi/package.nix
@@ -5,6 +5,7 @@
   cmake,
   zlib,
   enablePython ? true,
+  addBinToPathHook,
   python3Packages,
   testers,
 }:
@@ -44,15 +45,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = enablePython;
 
-  nativeInstallCheckInputs = with python3Packages; [
-    # biopython
-    numpy
-    pytestCheckHook
-  ];
-
-  preInstallCheck = ''
-    export PATH=$out/bin:$PATH
-  '';
+  nativeInstallCheckInputs =
+    with python3Packages;
+    [
+      # biopython
+      numpy
+      pytestCheckHook
+    ]
+    ++ [
+      addBinToPathHook
+    ];
 
   pytestFlagsArray = [ "../tests" ];
 
