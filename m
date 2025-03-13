From: "Oops418" <93655215+Oops418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.oops418.nix-env-picker: init at 0.0.4
Date: Thu, 13 Mar 2025 16:44:02 +0000
Message-ID: <389548.patch.f13def33bf6a@nixpkgs.nixlore.dev>
In-Reply-To: <389548@nixpkgs.nixlore.dev>
References: <389548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389548/commits/f13def33bf6a4c1261fb0375dcc382242da289fb
X-GitHub-Login: Oops418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 |  2 +-
 .../editors/vscode/extensions/default.nix       |  2 ++
 .../oops418.nix-env-picker/default.nix          | 17 +++++++++++++++++
 3 files changed, 20 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/oops418.nix-env-picker/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3e46f844eba8..4b2e74750d18 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17711,7 +17711,7 @@
     github = "Oops418";
     name = "Oops418";
     githubId = 93655215;
-  }
+  };
   oosquare = {
     name = "Justin Chen";
     email = "oosquare@outlook.com";
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4d858dd45bd4..9fe8ebebfa3a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3902,6 +3902,8 @@ let
         };
       };
 
+      oops418.nix-env-picker = callPackage ./oops418.nix-env-picker { };
+
       phind.phind = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "phind";
diff --git a/pkgs/applications/editors/vscode/extensions/oops418.nix-env-picker/default.nix b/pkgs/applications/editors/vscode/extensions/oops418.nix-env-picker/default.nix
new file mode 100644
index 000000000000..a9557af16a9d
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/oops418.nix-env-picker/default.nix
@@ -0,0 +1,17 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "nix-env-picker";
+    publisher = "io-github-oops418";
+    version = "0.0.4";
+    hash = "sha256-LGw7Pd72oVgMqhKPX1dV2EgluX0/4rvKVb7Fx2H6hOI=";
+  };
+  meta = {
+    description = "A Visual Studio Code extension for seamless switching between Nix shells and flakes.";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=io-github-oops418.nix-env-picker";
+    homepage = "https://github.com/Oops418/nix-env-picker";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.Oops418 ];
+  };
+}
