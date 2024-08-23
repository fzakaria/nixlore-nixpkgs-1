From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.typed-settings: add missing hypothesis dep
Date: Fri, 23 Aug 2024 13:13:08 +0000
Message-ID: <336777.patch.c783e2b32ef4@nixpkgs.nixlore.dev>
In-Reply-To: <336777@nixpkgs.nixlore.dev>
References: <336777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336777/commits/c783e2b32ef491fd6f304754b58b24d9123c6661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typed-settings/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/typed-settings/default.nix b/pkgs/development/python-modules/typed-settings/default.nix
index f093f43f1b8b..a39f18bad504 100644
--- a/pkgs/development/python-modules/typed-settings/default.nix
+++ b/pkgs/development/python-modules/typed-settings/default.nix
@@ -7,6 +7,7 @@
   click-option-group,
   fetchPypi,
   hatchling,
+  hypothesis,
   jinja2,
   pydantic,
   pytestCheckHook,
@@ -53,6 +54,7 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    hypothesis
     pytestCheckHook
     typing-extensions
   ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
