From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.pylance: add updateScript
Date: Thu, 22 Aug 2024 02:08:11 +0000
Message-ID: <336443.patch.a9e935718738@nixpkgs.nixlore.dev>
In-Reply-To: <336443@nixpkgs.nixlore.dev>
References: <336443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336443/commits/a9e9357187381c6cb5514674ed8db9227d528066
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylance/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
index 907fd2c82bb5..98e6c88aabc2 100644
--- a/pkgs/development/python-modules/pylance/default.nix
+++ b/pkgs/development/python-modules/pylance/default.nix
@@ -16,6 +16,7 @@
   polars,
   pytestCheckHook,
   tqdm,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -86,6 +87,14 @@ buildPythonPackage rec {
     "test_simple_predicates"
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--generate-lockfile"
+      "--lockfile-metadata-path"
+      "python"
+    ];
+  };
+
   meta = {
     description = "Python wrapper for Lance columnar format";
     homepage = "https://github.com/lancedb/lance";
