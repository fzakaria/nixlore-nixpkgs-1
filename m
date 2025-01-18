From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/39] python312Packages.django-auditlog: disable tests on darwin
Date: Sat, 18 Jan 2025 21:05:53 +0000
Message-ID: <374888.patch.359d71a0989a@nixpkgs.nixlore.dev>
In-Reply-To: <374888@nixpkgs.nixlore.dev>
References: <374888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374888/commits/359d71a0989a32a41813849f13436f3c06620ec8
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They fail during postgres startup:

> FATAL:  could not create shared memory segment: Cannot allocate memory
---
 pkgs/development/python-modules/django-auditlog/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/django-auditlog/default.nix b/pkgs/development/python-modules/django-auditlog/default.nix
index 387250090ded..880512f617de 100644
--- a/pkgs/development/python-modules/django-auditlog/default.nix
+++ b/pkgs/development/python-modules/django-auditlog/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -42,6 +43,8 @@ buildPythonPackage rec {
     postgresqlTestHook
   ];
 
+  doCheck = stdenv.hostPlatform.isLinux; # postgres fails to allocate shm on darwin
+
   postgresqlTestUserOptions = "LOGIN SUPERUSER";
 
   checkPhase = ''
