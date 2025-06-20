From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] python313Packages.django-appconf: fix
Date: Fri, 20 Jun 2025 07:40:03 +0000
Message-ID: <418357.patch.fbadb2cf62b9@nixpkgs.nixlore.dev>
In-Reply-To: <418357@nixpkgs.nixlore.dev>
References: <418357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418357/commits/fbadb2cf62b945feeb2e9e60977b989b4ac6b704
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-appconf/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/django-appconf/default.nix b/pkgs/development/python-modules/django-appconf/default.nix
index fe81b6122f3c..5ee39ce18ad2 100644
--- a/pkgs/development/python-modules/django-appconf/default.nix
+++ b/pkgs/development/python-modules/django-appconf/default.nix
@@ -6,6 +6,7 @@
   python,
   pythonOlder,
   setuptools,
+  legacy-cgi,
 }:
 
 buildPythonPackage rec {
@@ -31,6 +32,8 @@ buildPythonPackage rec {
     rm -r appconf
   '';
 
+  nativeCheckInputs = [ legacy-cgi ];
+
   checkPhase = ''
     runHook preCheck
 
