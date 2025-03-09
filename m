From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.simplekv: fix inputs
Date: Sun, 09 Mar 2025 08:57:51 +0000
Message-ID: <388393.patch.ab622dada3cb@nixpkgs.nixlore.dev>
In-Reply-To: <388393@nixpkgs.nixlore.dev>
References: <388393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388393/commits/ab622dada3cb65aebd6d7c8a45e9a2b20dbcc3ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simplekv/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simplekv/default.nix b/pkgs/development/python-modules/simplekv/default.nix
index 55daa60befe2..364b7156ba5f 100644
--- a/pkgs/development/python-modules/simplekv/default.nix
+++ b/pkgs/development/python-modules/simplekv/default.nix
@@ -26,8 +26,9 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    dulwich
+  dependencies = [ dulwich ];
+
+  nativeCheckInputs = [
     mock
     pytestCheckHook
     six
