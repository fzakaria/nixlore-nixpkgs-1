From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.hass-nabucasa: backport aiohttp 3.10.6 compat patch
Date: Mon, 02 Sep 2024 21:19:50 +0000
Message-ID: <339112.patch.c4a12396e526@nixpkgs.nixlore.dev>
In-Reply-To: <339112@nixpkgs.nixlore.dev>
References: <339112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339112/commits/c4a12396e52640f43076ce6f1e0781b60427f7bb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hass-nabucasa/default.nix           | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index 62ccb7ef91d0..c0ea7712615d 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -8,6 +8,7 @@
   ciso8601,
   cryptography,
   fetchFromGitHub,
+  fetchpatch2,
   pycognito,
   pyjwt,
   pytest-aiohttp,
@@ -34,8 +35,15 @@ buildPythonPackage rec {
     hash = "sha256-/sY/JijBCcGcbMjoX0yuhFIWvU+TFVN8sRxBx+CDVVs=";
   };
 
-  pythonRelaxDeps = [ "acme" ];
+  patches = [
+    (fetchpatch2 {
+      name = "aiohttp-3.10.6-compat.patch";
+      url = "https://github.com/NabuCasa/hass-nabucasa/commit/b53bc12924ca6260583e250f49f663b2d1c11541.patch";
+      hash = "sha256-Z5vTl0zuidFIo92Po8oLB0VfMC7c6mlq/mJkeHXOSpQ=";
+    })
+  ];
 
+  pythonRelaxDeps = [ "acme" ];
 
   build-system = [ setuptools ];
 
