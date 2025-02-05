From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emilua: add versionCheckHook
Date: Wed, 05 Feb 2025 19:39:07 +0000
Message-ID: <379682.patch.871de71ac775@nixpkgs.nixlore.dev>
In-Reply-To: <379682@nixpkgs.nixlore.dev>
References: <379682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379682/commits/871de71ac7756447919040d9f1999f662265ea29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/emilua/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index c72ee4b4bc02..9610d3fc7a1a 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -22,6 +22,7 @@
   cmake,
   asciidoctor,
   makeWrapper,
+  versionCheckHook,
   gitUpdater,
   enableIoUring ? false,
   emilua, # this package
@@ -119,6 +120,12 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail @sitePackages@ "${finalAttrs.passthru.sitePackages}"
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
     inherit boost;
