From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mongoengine: drop nose dependency
Date: Tue, 13 Aug 2024 22:25:09 +0000
Message-ID: <334487.patch.4e5f0455c35f@nixpkgs.nixlore.dev>
In-Reply-To: <334487@nixpkgs.nixlore.dev>
References: <334487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334487/commits/4e5f0455c35f4add01a16bc7ba5f2ad290ae7ac4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See changelog of 0.19.0:
> "Switch from nosetest to pytest as test runner #2114"
---
 pkgs/development/python-modules/mongoengine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mongoengine/default.nix b/pkgs/development/python-modules/mongoengine/default.nix
index e19289d09b50..9dd7ff86968b 100644
--- a/pkgs/development/python-modules/mongoengine/default.nix
+++ b/pkgs/development/python-modules/mongoengine/default.nix
@@ -6,7 +6,7 @@
   isPy27,
   six,
   blinker,
-  nose,
+  pytestCheckHook,
   pillow,
   coverage,
 }:
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    nose
+    pytestCheckHook
     pillow
     coverage
     blinker
