From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] helix: 25.01 -> 25.01.1
Date: Mon, 24 Mar 2025 14:25:31 +0000
Message-ID: <392722.patch.6e15bd5d44bf@nixpkgs.nixlore.dev>
In-Reply-To: <392722@nixpkgs.nixlore.dev>
References: <392722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392722/commits/6e15bd5d44bf2cf44c8f3a3b63c4232978625c47
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/helix-editor/helix/compare/None...25.01.1

Changelog: https://github.com/helix-editor/helix/blob/25.01.1/CHANGELOG.md
(cherry picked from commit 6ad44484f526c9c05c919ad3eb744de9f0f5db4e)
---
 pkgs/by-name/he/helix/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index 549e1ca1b2ba..a2657bfa83eb 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "helix";
-  version = "25.01";
+  version = "25.01.1";
 
   # This release tarball includes source code for the tree-sitter grammars,
   # which is not ordinarily part of the repository.
   src = fetchzip {
     url = "https://github.com/helix-editor/helix/releases/download/${version}/helix-${version}-source.tar.xz";
-    hash = "sha256-HyDsHimDug+8vX0wfon4pK0DEYH5402CDinp3EZpaWs=";
+    hash = "sha256-rN2eK+AoyDH+tL3yxTRQQQYHf0PoYK84FgrRwm/Wfjk=";
     stripRoot = false;
   };
 
-  cargoHash = "sha256-G3gJRI12JFk+A4DP65TOcD9jBJvNrb4aPr9V9uv4JP0=";
+  cargoHash = "sha256-PVUzRl8yu2ha2El904WQo+EzvjGb3bXp+BAtZNlxAkE=";
 
   nativeBuildInputs = [
     git
@@ -44,10 +44,6 @@ rustPlatform.buildRustPackage rec {
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
-  # `hx --version` outputs 25.1 instead of 25.01
-  preVersionCheck = ''
-    export version=${lib.replaceStrings [ ".0" ] [ "." ] version}
-  '';
   versionCheckProgram = "${placeholder "out"}/bin/hx";
   versionCheckProgramArg = [ "--version" ];
   doInstallCheck = true;
