From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.linien-common: fix build
Date: Thu, 12 Sep 2024 14:16:25 +0000
Message-ID: <341388.patch.ba8a16ff2061@nixpkgs.nixlore.dev>
In-Reply-To: <341388@nixpkgs.nixlore.dev>
References: <341388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341388/commits/ba8a16ff20613ed024b46a5c79cc339bcb1ee6f2
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/linien-common/default.nix           | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/linien-common/default.nix b/pkgs/development/python-modules/linien-common/default.nix
index 6904fccd83bf..f95b9af606cf 100644
--- a/pkgs/development/python-modules/linien-common/default.nix
+++ b/pkgs/development/python-modules/linien-common/default.nix
@@ -5,7 +5,7 @@
   setuptools,
   importlib-metadata,
   numpy,
-  rpyc4,
+  rpyc,
   scipy,
   appdirs,
   callPackage,
@@ -29,12 +29,14 @@ buildPythonPackage rec {
     export HOME=$(mktemp -d)
   '';
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  pythonRelaxDeps = [ "importlib-metadata" ];
+
+  dependencies = [
     importlib-metadata
     numpy
-    rpyc4
+    rpyc
     scipy
     appdirs
   ];
