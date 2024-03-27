From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] duplicity: add update script
Date: Wed, 27 Mar 2024 04:19:30 +0000
Message-ID: <299405.patch.74228bb627b3@nixpkgs.nixlore.dev>
In-Reply-To: <299405@nixpkgs.nixlore.dev>
References: <299405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299405/commits/74228bb627b33782c3122f35f5913b7a8e8baa7c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/duplicity/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
index 9ecc6f4d6e0c..1da3131f85b0 100644
--- a/pkgs/tools/backup/duplicity/default.nix
+++ b/pkgs/tools/backup/duplicity/default.nix
@@ -13,6 +13,7 @@
 , gettext
 , getconf
 , testers
+, nix-update-script
 }:
 
 let self = python3.pkgs.buildPythonApplication rec {
@@ -120,6 +121,10 @@ let self = python3.pkgs.buildPythonApplication rec {
   doCheck = true;
 
   passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex" "rel\.(.*)" ];
+    };
+
     tests.version = testers.testVersion {
       package = self;
     };
