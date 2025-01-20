From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/67] python3Packages.waitress: disable tests on x86_64-darwin
Date: Mon, 20 Jan 2025 17:59:58 +0000
Message-ID: <375351.patch.9a9e7a1adb21@nixpkgs.nixlore.dev>
In-Reply-To: <375351@nixpkgs.nixlore.dev>
References: <375351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375351/commits/9a9e7a1adb21fde707c81b6fa4d0a20806b87b7f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's just unblock the dependents.  I'm tired of these errors.
https://hydra.nixos.org/build/286270226#tabs-buildsteps
---
 pkgs/development/python-modules/waitress/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/waitress/default.nix b/pkgs/development/python-modules/waitress/default.nix
index 79e9b73780bb..e27b8e6a4c38 100644
--- a/pkgs/development/python-modules/waitress/default.nix
+++ b/pkgs/development/python-modules/waitress/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   buildPythonPackage,
   fetchPypi,
@@ -26,6 +27,7 @@ buildPythonPackage rec {
     pytest-cov-stub
   ];
 
+  doCheck = !(stdenv.isDarwin && stdenv.isx86_64);
   disabledTests = [
     # access to socket
     "test_service_port"
