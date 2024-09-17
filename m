From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i-pi: add missing, non-declared scipy dependency for the socket driver
Date: Tue, 17 Sep 2024 09:56:32 +0000
Message-ID: <342499.patch.0ef59ee4e620@nixpkgs.nixlore.dev>
In-Reply-To: <342499@nixpkgs.nixlore.dev>
References: <342499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342499/commits/0ef59ee4e6209d34f57468bac17d7ed2d3e74415
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/i-pi/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/i-pi/default.nix b/pkgs/development/python-modules/i-pi/default.nix
index 8f62f52f6536..2ad38a1ea4ac 100644
--- a/pkgs/development/python-modules/i-pi/default.nix
+++ b/pkgs/development/python-modules/i-pi/default.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   setuptools,
   numpy,
+  scipy,
   distutils,
   pytestCheckHook,
   mock,
@@ -32,7 +33,10 @@ buildPythonPackage rec {
     makeWrapper
   ];
 
-  dependencies = [ numpy ];
+  dependencies = [
+    numpy
+    scipy
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
