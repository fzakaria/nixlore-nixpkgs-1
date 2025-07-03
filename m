From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] noseyparker: add versionCheckHook
Date: Thu, 03 Jul 2025 08:34:50 +0000
Message-ID: <422012.patch.06c5a2133c70@nixpkgs.nixlore.dev>
In-Reply-To: <422012@nixpkgs.nixlore.dev>
References: <422012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422012/commits/06c5a2133c70f0f1f2d94c1f4456d0d4e462e80c
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noseyparker/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/no/noseyparker/package.nix b/pkgs/by-name/no/noseyparker/package.nix
index 69b5249e3975..f7a417f3f8dc 100644
--- a/pkgs/by-name/no/noseyparker/package.nix
+++ b/pkgs/by-name/no/noseyparker/package.nix
@@ -8,6 +8,7 @@
   vectorscan,
   openssl,
   pkg-config,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -52,6 +53,13 @@ rustPlatform.buildRustPackage rec {
 
   OPENSSL_NO_VENDOR = 1;
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/noseyparker-cli";
+  versionCheckProgramArg = "--version";
+
   meta = {
     description = "Find secrets and sensitive information in textual data";
     mainProgram = "noseyparker";
