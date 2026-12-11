From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.github.copilot{,-chat}: drop
Date: Fri, 11 Dec 2026 13:00:59 +0000
Message-ID: <600787.patch.53d76cd79d77@nixpkgs.nixlore.dev>
In-Reply-To: <600787@nixpkgs.nixlore.dev>
References: <600787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600787/commits/53d76cd79d77d8a186d68a9c17eb966dd3bad6d1
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 .../editors/vscode/extensions/default.nix     |  6 ++----
 .../github.copilot-chat/default.nix           | 21 -------------------
 .../extensions/github.copilot/default.nix     | 21 -------------------
 3 files changed, 2 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/applications/editors/vscode/extensions/github.copilot-chat/default.nix
 delete mode 100644 pkgs/applications/editors/vscode/extensions/github.copilot/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index fff8aeafd776..4a88f6cb3cb9 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1982,10 +1982,6 @@ let
         };
       };
 
-      github.copilot = callPackage ./github.copilot { };
-
-      github.copilot-chat = callPackage ./github.copilot-chat { };
-
       github.github-vscode-theme = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "github-vscode-theme";
@@ -5687,6 +5683,8 @@ let
     dendron.dendron-markdown-preview-enhanced = throw "dendron.dendron-markdown-preview-enhanced has been removed from the VSCode marketplace."; # Added 2025-08-21
     equinusocio.vsc-material-theme = throw "'equinusocio.vsc-material-theme' has been removed due to security concerns. The extension contained potentially malicious code and was taken down."; # Added 2025-02-28
     equinusocio.vsc-material-theme-icons = throw "'equinusocio.vsc-material-theme-icons' has been removed due to security concerns. The extension contained potentially malicious code and was taken down."; # Added 2025-02-28
+    github.copilot = throw "'github.copilot' has been removed due to upstream deprecation"; # Added 2026-12-11
+    github.copilot-chat = throw "'github.copilot-chat' has been removed because it is moved to be part of VS Code"; # Added 2026-12-11
     influxdata.flux = throw "'influxdata.flux' has been removed due to being unmaintained upstream"; # Added 2025-12-09
     jakebecker.elixir-ls = throw "jakebecker.elixir-ls is deprecated in favor of elixir-lsp.vscode-elixir-ls"; # Added 2024-05-29
     jpoissonnier.vscode-styled-components = throw "jpoissonnier.vscode-styled-components is deprecated in favor of styled-components.vscode-styled-components"; # Added 2024-05-29
diff --git a/pkgs/applications/editors/vscode/extensions/github.copilot-chat/default.nix b/pkgs/applications/editors/vscode/extensions/github.copilot-chat/default.nix
deleted file mode 100644
index f6c355e0ed3e..000000000000
--- a/pkgs/applications/editors/vscode/extensions/github.copilot-chat/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  lib,
-  vscode-utils,
-}:
-
-vscode-utils.buildVscodeMarketplaceExtension {
-  mktplcRef = {
-    publisher = "github";
-    name = "copilot-chat";
-    version = "0.48.1";
-    hash = "sha256-eFLfYMFxvgtZtmwLsxfneMjD4jOg8/Uk0Eu/6+A6odY=";
-  };
-
-  meta = {
-    description = "GitHub Copilot Chat is a companion extension to GitHub Copilot that houses experimental chat features";
-    downloadPage = "https://marketplace.visualstudio.com/items?itemName=GitHub.copilot-chat";
-    homepage = "https://github.com/features/copilot";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/editors/vscode/extensions/github.copilot/default.nix b/pkgs/applications/editors/vscode/extensions/github.copilot/default.nix
deleted file mode 100644
index c6729872d6f6..000000000000
--- a/pkgs/applications/editors/vscode/extensions/github.copilot/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  lib,
-  vscode-utils,
-}:
-
-vscode-utils.buildVscodeMarketplaceExtension {
-  mktplcRef = {
-    publisher = "github";
-    name = "copilot";
-    version = "1.388.0";
-    hash = "sha256-7RjK8+PNI+rIuRQfCwpvswAiz991dacRO2qYhcv1vhk=";
-  };
-
-  meta = {
-    description = "GitHub Copilot uses OpenAI Codex to suggest code and entire functions in real-time right from your editor";
-    downloadPage = "https://marketplace.visualstudio.com/items?itemName=GitHub.copilot";
-    homepage = "https://github.com/features/copilot";
-    license = lib.licenses.unfree;
-    maintainers = [ lib.maintainers.Zimmi48 ];
-  };
-}
