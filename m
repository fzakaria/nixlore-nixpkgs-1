From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rapidgzip: fix build; relax setuptools dependency
Date: Sun, 27 Apr 2025 08:00:29 +0000
Message-ID: <402229.patch.4614c32b677c@nixpkgs.nixlore.dev>
In-Reply-To: <402229@nixpkgs.nixlore.dev>
References: <402229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402229/commits/4614c32b677cad2fed6d91c7c62fb33830dbe4bc
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rapidgzip/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/rapidgzip/default.nix b/pkgs/development/python-modules/rapidgzip/default.nix
index ec89e760611b..5d60a3e96d5f 100644
--- a/pkgs/development/python-modules/rapidgzip/default.nix
+++ b/pkgs/development/python-modules/rapidgzip/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-fTXwrxZXtAUakMPAwsDSQz886Dnbkw/b7T1lFt4qXfE=";
   };
 
+  prePatch = ''
+    # pythonRelaxDeps doesn't work here
+    substituteInPlace pyproject.toml --replace-fail "setuptools >= 61.2, < 72" "setuptools"
+  '';
+
   nativeBuildInputs = [
     cython
     nasm
