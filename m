From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3Packages.django-storages: Add missing test dependency
Date: Tue, 22 Oct 2024 00:13:30 +0000
Message-ID: <350376.patch.8599db33be9f@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/8599db33be9f5ee87691e297884fff28476810fa
X-GitHub-Login: keatonhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-storages/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/django-storages/default.nix b/pkgs/development/python-modules/django-storages/default.nix
index 705788845845..28111a2db07b 100644
--- a/pkgs/development/python-modules/django-storages/default.nix
+++ b/pkgs/development/python-modules/django-storages/default.nix
@@ -15,6 +15,7 @@
   pythonOlder,
   rsa,
   setuptools,
+  pynacl,
   fetchpatch,
 }:
 
@@ -63,6 +64,8 @@ buildPythonPackage rec {
     rsa
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
+  checkInputs = [ pynacl ];
+
   pythonImportsCheck = [ "storages" ];
 
   env.DJANGO_SETTINGS_MODULE = "tests.settings";
