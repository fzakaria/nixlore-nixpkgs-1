From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-auditlog: disable tests on darwin
Date: Sat, 18 Jan 2025 17:13:33 +0000
Message-ID: <374851.patch.359d71a0989a@nixpkgs.nixlore.dev>
In-Reply-To: <374851@nixpkgs.nixlore.dev>
References: <374851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374851/commits/359d71a0989a32a41813849f13436f3c06620ec8
X-GitHub-Login: mweinelt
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
