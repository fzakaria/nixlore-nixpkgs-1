From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.yzane.markdown-pdf: init at 1.5.0
Date: Mon, 07 Oct 2024 04:54:37 +0000
Message-ID: <347015.patch.1bbfbb0680e5@nixpkgs.nixlore.dev>
In-Reply-To: <347015@nixpkgs.nixlore.dev>
References: <347015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347015/commits/1bbfbb0680e52c821f8b706571edeefb990d86c9
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/yzane.markdown-pdf/default.nix | 31 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c697b132534f..55158b601379 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5393,6 +5393,8 @@ let
         };
       };
 
+      yzane.markdown-pdf = callPackage ./yzane.markdown-pdf { };
+
       yzhang.dictionary-completion = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "yzhang";
diff --git a/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix b/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix
new file mode 100644
index 000000000000..8022813e9931
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/yzane.markdown-pdf/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  vscode-utils,
+  jq,
+  moreutils,
+  ungoogled-chromium,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "markdown-pdf";
+    publisher = "yzane";
+    version = "1.5.0";
+    hash = "sha256-aiifZgHXC4GUEbkKAbLc0p/jUZxp1jF/J1Y/KIyvLIE=";
+  };
+  nativeBuildInputs = [
+    jq
+    moreutils
+  ];
+  postInstall = ''
+    jq '.contributes.configuration.properties."markdown-pdf.executablePath".default = "${lib.getExe ungoogled-chromium}"' $out/$installPrefix/package.json | sponge $out/$installPrefix/package.json
+  '';
+  meta = {
+    description = "Converts Markdown files to pdf, html, png or jpeg files";
+    homepage = "https://github.com/yzane/vscode-markdown-pdf#readme";
+    changelog = "https://github.com/yzane/vscode-markdown-pdf/blob/master/CHANGELOG.md";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=yzane.markdown-pdf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
