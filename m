From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] python311Packages.flet: relax packaging constraint
Date: Thu, 28 Mar 2024 15:52:33 +0000
Message-ID: <299786.patch.d4e713934687@nixpkgs.nixlore.dev>
In-Reply-To: <299786@nixpkgs.nixlore.dev>
References: <299786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299786/commits/d4e713934687eba999f6c99e40b5853a5f8ea4a0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flet/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
index 0dbed81022a6..3e9a7d1f7bf0 100644
--- a/pkgs/development/python-modules/flet/default.nix
+++ b/pkgs/development/python-modules/flet/default.nix
@@ -36,9 +36,10 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
-    "websockets"
     "cookiecutter"
+    "packaging"
     "watchdog"
+    "websockets"
   ];
 
   propagatedBuildInputs = [
