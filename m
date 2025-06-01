From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ncdu: specify versionCheckProgramArg explicitly
Date: Sun, 01 Jun 2025 01:23:50 +0000
Message-ID: <412795.patch.2cfd05957278@nixpkgs.nixlore.dev>
In-Reply-To: <412795@nixpkgs.nixlore.dev>
References: <412795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412795/commits/2cfd05957278f0da22ea4ca80d3dd481d2716260
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ab6e46604d6627c3f54791ce32a136c792719390)
---
 pkgs/by-name/nc/ncdu/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
index 1bcecae210ba..533536a468bc 100644
--- a/pkgs/by-name/nc/ncdu/package.nix
+++ b/pkgs/by-name/nc/ncdu/package.nix
@@ -38,9 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     installManPage ncdu.1
   '';
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
   passthru.tests.version = testers.testVersion {
