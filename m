From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] python312Packages.horizon-eda: build without osmesa
Date: Wed, 19 Feb 2025 17:12:55 +0000
Message-ID: <383432.patch.888487a7463b@nixpkgs.nixlore.dev>
In-Reply-To: <383432@nixpkgs.nixlore.dev>
References: <383432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383432/commits/888487a7463b3e9c4470fa795ae9a371a89595ec
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/horizon-eda/default.nix | 3 ---
 pkgs/top-level/python-packages.nix                      | 2 +-
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/horizon-eda/default.nix b/pkgs/development/python-modules/horizon-eda/default.nix
index f1b64a71ae32..e444dc2705ca 100644
--- a/pkgs/development/python-modules/horizon-eda/default.nix
+++ b/pkgs/development/python-modules/horizon-eda/default.nix
@@ -1,7 +1,6 @@
 {
   buildPythonPackage,
   horizon-eda,
-  mesa,
   pycairo,
   python,
   pythonOlder,
@@ -24,8 +23,6 @@ buildPythonPackage {
   disabled = pythonOlder "3.9";
 
   buildInputs = base.buildInputs ++ [
-    mesa
-    mesa.osmesa
     python
   ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d781f386f10b..6a9fc437c31b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6099,7 +6099,7 @@ self: super: with self; {
   hopcroftkarp = callPackage ../development/python-modules/hopcroftkarp { };
 
   horizon-eda = callPackage ../development/python-modules/horizon-eda {
-    inherit (pkgs) horizon-eda mesa;
+    inherit (pkgs) horizon-eda;
   };
 
   howdoi = callPackage ../development/python-modules/howdoi { };
