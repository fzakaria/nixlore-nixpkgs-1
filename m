From: "Siddhartha Sahu" <dev@sdht.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix: add versionCheckHook
Date: Tue, 04 Mar 2025 00:21:05 +0000
Message-ID: <386879.patch.431ceb3f8e26@nixpkgs.nixlore.dev>
In-Reply-To: <386879@nixpkgs.nixlore.dev>
References: <386879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386879/commits/431ceb3f8e26b91f85d1926142794bc8b2023d3d
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuzu/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ku/kuzu/package.nix b/pkgs/by-name/ku/kuzu/package.nix
index 93ea75c402c8..d4294d9a6caa 100644
--- a/pkgs/by-name/ku/kuzu/package.nix
+++ b/pkgs/by-name/ku/kuzu/package.nix
@@ -5,6 +5,7 @@
   ninja,
   python3,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,6 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = [ "--version" ];
+
   meta = {
     changelog = "https://github.com/kuzudb/kuzu/releases/tag/v${finalAttrs.version}";
     description = "Embeddable property graph database management system";
