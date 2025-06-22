From: "Felix Kimmel" <felix.kimmel@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.mkhl.shfmt: init at 1.3.1
Date: Sun, 22 Jun 2025 09:57:28 +0000
Message-ID: <418951.patch.de113bb486de@nixpkgs.nixlore.dev>
In-Reply-To: <418951@nixpkgs.nixlore.dev>
References: <418951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418951/commits/de113bb486de05a6790b351b01b326f449d75a76
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../vscode/extensions/mkhl.shfmt/default.nix  | 28 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/mkhl.shfmt/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 963b48977134..384139672b87 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3241,6 +3241,8 @@ let
         };
       };
 
+      mkhl.shfmt = callPackage ./mkhl.shfmt { };
+
       mongodb.mongodb-vscode = callPackage ./mongodb.mongodb-vscode { };
 
       moshfeu.compare-folders = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/mkhl.shfmt/default.nix b/pkgs/applications/editors/vscode/extensions/mkhl.shfmt/default.nix
new file mode 100644
index 000000000000..84c2bd9a93a0
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/mkhl.shfmt/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  vscode-utils,
+  jq,
+  shfmt,
+  moreutils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "shfmt";
+    publisher = "mkhl";
+    version = "1.3.1";
+    hash = "sha256-V7pXPwabmUJLC/T0X4dsc52IZa7SaN70zd4mCjqk4X4=";
+  };
+
+  postInstall = ''
+    cd "$out/$installPrefix"
+    ${lib.getExe jq} '.contributes.configuration.properties."shfmt.executablePath".default = "${lib.getExe shfmt}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
+  '';
+
+  meta = {
+    description = "Extension uses shfmt to provide a formatter for shell script documents";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=mkhl.shfmt";
+    homepage = "https://codeberg.org/mkhl/vscode-shfmt";
+    license = lib.licenses.bsd0;
+    maintainers = [ lib.maintainers.therobot2105 ];
+  };
+}
