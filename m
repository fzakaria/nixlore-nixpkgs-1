From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python312Packages.datalad-next: remove vendored versioneer
Date: Tue, 23 Jul 2024 12:53:48 +0000
Message-ID: <329403.patch.e89304a6e803@nixpkgs.nixlore.dev>
In-Reply-To: <329403@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403/commits/e89304a6e803e0dfb4165fc59815732228603629
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/datalad-next/default.nix           | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
index 23192114502f..19b651db3ac6 100644
--- a/pkgs/development/python-modules/datalad-next/default.nix
+++ b/pkgs/development/python-modules/datalad-next/default.nix
@@ -14,6 +14,7 @@
   setuptools,
   openssh,
   unzip,
+  versioneer,
   webdavclient3,
 }:
 
@@ -29,9 +30,17 @@ buildPythonPackage rec {
     hash = "sha256-fqP6nG2ncDRg48kvlsmPjNBOzfQp9+7wTcGvsYVrRzA=";
   };
 
+  postPatch = ''
+    # Remove vendorized versioneer.py
+    rm versioneer.py
+  '';
+
   nativeBuildInputs = [ git ];
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    versioneer
+  ];
 
   dependencies = [
     annexremote
