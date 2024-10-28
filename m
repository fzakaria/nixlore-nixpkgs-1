From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.django-storages: Add missing test dependency
Date: Mon, 28 Oct 2024 08:33:09 +0000
Message-ID: <351838.patch.a7c4257694ac@nixpkgs.nixlore.dev>
In-Reply-To: <351838@nixpkgs.nixlore.dev>
References: <351838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351838/commits/a7c4257694acda84e8f85e33f0daaf1fb6f904cb
X-GitHub-Login: onny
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
