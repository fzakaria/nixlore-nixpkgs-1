From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.htseq: add update script
Date: Thu, 02 May 2024 09:38:08 +0000
Message-ID: <308478.patch.1a9e2e0b2ff0@nixpkgs.nixlore.dev>
In-Reply-To: <308478@nixpkgs.nixlore.dev>
References: <308478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308478/commits/1a9e2e0b2ff07c5d8e87bd54c2fd47f356f70ac9
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/htseq/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/htseq/default.nix b/pkgs/development/python-modules/htseq/default.nix
index 1e95f31739b8..6e36c7dd53de 100644
--- a/pkgs/development/python-modules/htseq/default.nix
+++ b/pkgs/development/python-modules/htseq/default.nix
@@ -9,6 +9,7 @@
   python,
   isPy27,
   isPy3k,
+  nix-update-script,
 }:
 buildPythonPackage rec {
   version = "0.12.4";
@@ -37,6 +38,13 @@ buildPythonPackage rec {
       ${python.interpreter} python3/test/test_general.py
     '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "release_(.+)"
+    ];
+  };
+
   meta = with lib; {
     homepage = "https://htseq.readthedocs.io/";
     description = "A framework to work with high-throughput sequencing data";
