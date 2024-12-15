From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.mcdreforged: add updateScript
Date: Sun, 15 Dec 2024 13:51:22 +0000
Message-ID: <365373.patch.7aac4f4921d7@nixpkgs.nixlore.dev>
In-Reply-To: <365373@nixpkgs.nixlore.dev>
References: <365373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365373/commits/7aac4f4921d7416be1ed6ec0e8598ebbe202e404
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcdreforged/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/mcdreforged/default.nix b/pkgs/development/python-modules/mcdreforged/default.nix
index c86318481bcf..6fe6d1dafcdd 100644
--- a/pkgs/development/python-modules/mcdreforged/default.nix
+++ b/pkgs/development/python-modules/mcdreforged/default.nix
@@ -16,6 +16,7 @@
   pathspec,
   pytestCheckHook,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -53,6 +54,8 @@ buildPythonPackage rec {
 
   versionCheckProgramArg = [ "--version" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Rewritten version of MCDaemon, a python tool to control your Minecraft server";
     homepage = "https://mcdreforged.com";
