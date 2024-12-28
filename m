From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-compat: fix build by patching tests
Date: Sat, 28 Dec 2024 10:57:10 +0000
Message-ID: <368789.patch.b46391419521@nixpkgs.nixlore.dev>
In-Reply-To: <368789@nixpkgs.nixlore.dev>
References: <368789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368789/commits/b46391419521ad8ec4c57403b9b5e7e81bee2c63
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: https://github.com/ansible/ansible-compat/pull/420
Hydra: https://hydra.nixos.org/build/283196918/log
---
 .../python-modules/ansible-compat/default.nix          | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index 68eb5fb6a75e..9a7403257791 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -12,6 +12,7 @@
   setuptools-scm,
   subprocess-tee,
   pythonOlder,
+  fetchpatch2,
 }:
 
 buildPythonPackage rec {
@@ -27,6 +28,15 @@ buildPythonPackage rec {
     hash = "sha256-n/ICReG9nemyOjZ5AlJKsOEfvPt0GDGZbaXaW2Crld8=";
   };
 
+  patches = [
+    # Patch incompatibility between tests and ansible-core
+    # TODO: remove when new release is out
+    (fetchpatch2 {
+      url = "https://github.com/ansible/ansible-compat/commit/39729217f41282884414c4b19f3c5156383fedc5.patch?full_index=1";
+      hash = "sha256-zvBrL7zLIAXQCPiMeHseTjjkIJToV3naXz7xpdXBDhk=";
+    })
+  ];
+
   nativeBuildInputs = [
     setuptools
     setuptools-scm
