From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/59] python3Packages.apt-repo: disable tests (network required)
Date: Tue, 06 May 2025 04:48:59 +0000
Message-ID: <404557.patch.a823ebc5b6e9@nixpkgs.nixlore.dev>
In-Reply-To: <404557@nixpkgs.nixlore.dev>
References: <404557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404557/commits/a823ebc5b6e9000b3141a90dcd20c78bf625bcaa
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apt-repo/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/apt-repo/default.nix b/pkgs/development/python-modules/apt-repo/default.nix
index 05cf66705bdf..53063db2eb64 100644
--- a/pkgs/development/python-modules/apt-repo/default.nix
+++ b/pkgs/development/python-modules/apt-repo/default.nix
@@ -5,7 +5,6 @@
 
   buildPythonPackage,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
@@ -13,7 +12,6 @@ buildPythonPackage {
   pname = "apt-repo";
   version = "0.5-unstable-2023-09-27";
   pyproject = true;
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "brennerm";
@@ -24,7 +22,8 @@ buildPythonPackage {
   passthru.updateScript = unstableGitUpdater { };
 
   build-system = [ setuptools ];
-  nativeBuildInputs = [ pytestCheckHook ];
+
+  doCheck = false; # All tests require a network connection
 
   pythonImportsCheck = [ "apt_repo" ];
 
