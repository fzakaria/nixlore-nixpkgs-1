From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vscode-extensions.ms-python.flake8: init at 2023.10.0
Date: Sat, 20 Jul 2024 08:22:21 +0000
Message-ID: <328616.patch.dea1ea32222a@nixpkgs.nixlore.dev>
In-Reply-To: <328616@nixpkgs.nixlore.dev>
References: <328616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328616/commits/dea1ea32222a6452efe2c16724dfd15b21d37d44
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 66b3362cc9c4..26db8eaac3bd 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3190,6 +3190,22 @@ let
         };
       };
 
+      ms-python.flake8 = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "flake8";
+          publisher = "ms-python";
+          version = "2023.10.0";
+          hash = "sha256-4Vjw8yJPrxLg0hcoTw8AEBEcmQ9sEUNqFaHLxICks0E=";
+        };
+        meta = with lib; {
+          description = "Python linting support for VS Code using Flake8";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-python.flake8";
+          homepage = "https://github.com/microsoft/vscode-flake8";
+          license = licenses.mit;
+          maintainers = with lib.maintainers; [ amadejkastelic ];
+        };
+      };
+
       ms-python.isort = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "isort";
