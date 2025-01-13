From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.rmsd: enable tests
Date: Mon, 13 Jan 2025 21:05:13 +0000
Message-ID: <373555.patch.cfd43ead5622@nixpkgs.nixlore.dev>
In-Reply-To: <373555@nixpkgs.nixlore.dev>
References: <373555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373555/commits/cfd43ead56226631f767be51c689df46c5ccccfe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rmsd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/rmsd/default.nix b/pkgs/development/python-modules/rmsd/default.nix
index 825016480b35..6a3664440a78 100644
--- a/pkgs/development/python-modules/rmsd/default.nix
+++ b/pkgs/development/python-modules/rmsd/default.nix
@@ -5,6 +5,7 @@
   numpy,
   scipy,
   setuptools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -26,6 +27,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "rmsd" ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   meta = with lib; {
     description = "Calculate root-mean-square deviation (RMSD) between two sets of cartesian coordinates";
     mainProgram = "calculate_rmsd";
