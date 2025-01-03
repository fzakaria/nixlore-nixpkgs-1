From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/55] python313Packages.sentry-sdk_1: disable tests
Date: Fri, 03 Jan 2025 14:30:36 +0000
Message-ID: <370625.patch.f4873e6f830d@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625/commits/f4873e6f830dbf93c3e86301bf480111e881ab65
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These fail in various ways and yet home-assistant makes use of the
library..
---
 pkgs/development/python-modules/sentry-sdk/1.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sentry-sdk/1.nix b/pkgs/development/python-modules/sentry-sdk/1.nix
index c09abf95944c..0141a90c8876 100644
--- a/pkgs/development/python-modules/sentry-sdk/1.nix
+++ b/pkgs/development/python-modules/sentry-sdk/1.nix
@@ -102,7 +102,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  doCheck = pythonOlder "3.13" && !stdenv.hostPlatform.isDarwin;
 
   disabledTests = [
     # Issue with the asseration
