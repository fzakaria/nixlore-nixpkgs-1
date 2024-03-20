From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.aiorpcx: add optional-dependencies
Date: Wed, 20 Mar 2024 17:04:42 +0000
Message-ID: <297491.patch.49e2dd47ada8@nixpkgs.nixlore.dev>
In-Reply-To: <297491@nixpkgs.nixlore.dev>
References: <297491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297491/commits/49e2dd47ada8b43ec4c7f34db205ba507d17e5fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiorpcx/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/aiorpcx/default.nix b/pkgs/development/python-modules/aiorpcx/default.nix
index cd7c14148f88..29355db7eccd 100644
--- a/pkgs/development/python-modules/aiorpcx/default.nix
+++ b/pkgs/development/python-modules/aiorpcx/default.nix
@@ -4,6 +4,7 @@
 , pythonOlder
 , attrs
 , setuptools
+, websockets
 }:
 
 buildPythonPackage rec {
@@ -27,6 +28,12 @@ buildPythonPackage rec {
     attrs
   ];
 
+  passthru.optional-dependencies = {
+    ws = [
+      websockets
+    ];
+  };
+
   # Checks needs internet access
   doCheck = false;
 
