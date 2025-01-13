From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rns: add bleak
Date: Mon, 13 Jan 2025 08:15:35 +0000
Message-ID: <373384.patch.9143f9fb3cd4@nixpkgs.nixlore.dev>
In-Reply-To: <373384@nixpkgs.nixlore.dev>
References: <373384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373384/commits/9143f9fb3cd49076438861e9f2498f0e2e47d4a1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bleak is an optional requirement when using the RNode interface
over BLE and propably the most common use case
---
 pkgs/development/python-modules/rns/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
index e994e00d0f19..109dbdc33c43 100644
--- a/pkgs/development/python-modules/rns/default.nix
+++ b/pkgs/development/python-modules/rns/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  bleak,
   buildPythonPackage,
   cryptography,
   esptool,
@@ -34,6 +35,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
+    bleak
     cryptography
     netifaces
     pyserial
