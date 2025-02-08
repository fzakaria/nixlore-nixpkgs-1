From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.mypy-type-checker: do not set default `mypy` path
Date: Sat, 08 Feb 2025 12:16:34 +0000
Message-ID: <380338.patch.1004b767a493@nixpkgs.nixlore.dev>
In-Reply-To: <380338@nixpkgs.nixlore.dev>
References: <380338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380338/commits/1004b767a493b32b439401d207075eb88e3baca1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ms-python.mypy-type-checker/default.nix        | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.mypy-type-checker/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.mypy-type-checker/default.nix
index 6119ebca6c6e..67f045c70787 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.mypy-type-checker/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.mypy-type-checker/default.nix
@@ -1,9 +1,6 @@
 {
   lib,
   vscode-utils,
-  mypy,
-  jq,
-  moreutils,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -14,17 +11,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     hash = "sha256-boKUxLOAgQJP13zX/NMhg1MtcrPVQJt5gLbxI7gVSu4=";
   };
 
-  buildInputs = [ mypy ];
-
-  nativeBuildInputs = [
-    jq
-    moreutils
-  ];
-
-  postInstall = ''
-    jq '.contributes.configuration.properties."mypy-type-checker.path".default = "${lib.getExe mypy}"' $out/$installPrefix/package.json | sponge $out/$installPrefix/package.json
-  '';
-
   meta = {
     changelog = "https://github.com/microsoft/vscode-mypy/releases";
     description = "VSCode extension for type checking support for Python files using Mypy";
