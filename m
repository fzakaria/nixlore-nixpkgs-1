From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sphinx-issues: mark broken on native RISC-V
Date: Sat, 10 May 2025 04:03:18 +0000
Message-ID: <405776.patch.bed1a8a2193e@nixpkgs.nixlore.dev>
In-Reply-To: <405776@nixpkgs.nixlore.dev>
References: <405776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405776/commits/bed1a8a2193e6b7a7bb5f4ee46e948d9efd89f35
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-issues/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx-issues/default.nix b/pkgs/development/python-modules/sphinx-issues/default.nix
index 65d224bb9cca..7854d7440cb9 100644
--- a/pkgs/development/python-modules/sphinx-issues/default.nix
+++ b/pkgs/development/python-modules/sphinx-issues/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   sphinx,
   fetchFromGitHub,
@@ -21,6 +22,8 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ sphinx ];
 
   meta = with lib; {
+    # sphinx requires GHC which does not support native RISC-V
+    broken = stdenv.hostPlatform == stdenv.targetPlatform && stdenv.hostPlatform.isRiscV64;
     homepage = "https://github.com/sloria/sphinx-issues";
     description = "Sphinx extension for linking to your project's issue tracker";
     license = licenses.mit;
