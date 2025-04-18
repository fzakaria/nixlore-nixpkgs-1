From: "JeanCASPAR" <55629512+JeanCASPAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.tecosaur.latex-utilities: init at 0.4.14
Date: Fri, 18 Apr 2025 20:28:58 +0000
Message-ID: <399845.patch.4f5f74421fb6@nixpkgs.nixlore.dev>
In-Reply-To: <399845@nixpkgs.nixlore.dev>
References: <399845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399845/commits/4f5f74421fb6853f879200f5d6437efbac8dcdb0
X-GitHub-Login: JeanCASPAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/tecosaur/LaTeX-Utilities/releases/tag/v0.4.14
---
 .../editors/vscode/extensions/default.nix     |  2 +
 .../tecosaur.latex-utilities/default.nix      | 38 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b616f280edfd..bc105bc15090 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4870,6 +4870,8 @@ let
         };
       };
 
+      tecosaur.latex-utilities = callPackage ./tecosaur.latex-utilities { };
+
       tekumara.typos-vscode = callPackage ./tekumara.typos-vscode { };
 
       theangryepicbanana.language-pascal = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix b/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix
new file mode 100644
index 000000000000..61a582529ba2
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  vscode-utils,
+  jq,
+  moreutils,
+  texlivePackages,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
+  mktplcRef = {
+    name = "latex-utilities";
+    publisher = "tecosaur";
+    version = "0.4.14";
+    hash = "sha256-GsbHzFcN56UbcaqFN9s+6u/KjUBn8tmks2ihK0pg3Ds=";
+  };
+
+  nativeBuildInputs = [
+    jq
+    moreutils
+  ];
+
+  buildInputs = [ texlivePackages.texcount ];
+
+  postInstall = ''
+    cd "$out/$installPrefix"
+    echo -n ${finalAttrs.version} > VERSION
+    jq '.contributes.configuration.properties."latex-utilities.countWord.path".default = "${texlivePackages.texcount}/bin/texcount"' package.json | sponge package.json
+  '';
+
+  meta = {
+    description = "Add-on to the Visual Studio Code extension LaTeX Workshop";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=tecosaur.latex-utilities";
+    homepage = "https://github.com/tecosaur/LaTeX-Utilities";
+    changelog = "https://marketplace.visualstudio.com/items/tecosaur.latex-utilities/changelog";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jeancaspar ];
+  };
+})
