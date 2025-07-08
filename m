From: "Ludovic Ortega" <ludovic.ortega@adminafk.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.llvm-vs-code-extensions.lldb-dap: init at 0.2.15
Date: Tue, 08 Jul 2025 15:42:46 +0000
Message-ID: <423517.patch.1a7d3e42e607@nixpkgs.nixlore.dev>
In-Reply-To: <423517@nixpkgs.nixlore.dev>
References: <423517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423517/commits/1a7d3e42e607e03a97b6b7e9be638d9375077649
X-GitHub-Login: M0NsTeRRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovic Ortega <ludovic.ortega@adminafk.fr>
---
 .../editors/vscode/extensions/default.nix      |  2 ++
 .../default.nix                                | 18 ++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/llvm-vs-code-extensions.lldb-dap/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index ca5b4a3e6dbc..401fe49d48aa 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2978,6 +2978,8 @@ let
 
       llvm-org.lldb-vscode = llvmPackages.lldb;
 
+      llvm-vs-code-extensions.lldb-dap = callPackage ./llvm-vs-code-extensions.lldb-dap { };
+
       llvm-vs-code-extensions.vscode-clangd = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "llvm-vs-code-extensions";
diff --git a/pkgs/applications/editors/vscode/extensions/llvm-vs-code-extensions.lldb-dap/default.nix b/pkgs/applications/editors/vscode/extensions/llvm-vs-code-extensions.lldb-dap/default.nix
new file mode 100644
index 000000000000..00b1fbf8a7a6
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/llvm-vs-code-extensions.lldb-dap/default.nix
@@ -0,0 +1,18 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "lldb-dap";
+    publisher = "llvm-vs-code-extensions";
+    version = "0.2.15";
+    hash = "sha256-Xr/TUpte9JqdvQ8eoD0l8ztg0tR8qwX/Ju1eVU6Xc0s=";
+  };
+
+  meta = {
+    description = "Debugging with LLDB in Visual Studio Code";
+    downloadPage = "hhttps://marketplace.visualstudio.com/items?itemName=llvm-vs-code-extensions.lldb-dap";
+    homepage = "https://github.com/llvm/llvm-project";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.m0nsterrr ];
+  };
+}
