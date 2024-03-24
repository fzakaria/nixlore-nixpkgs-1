From: "Kahlenden" <nhatkhanh2k5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.ollama: init at 0.5.0
Date: Sun, 24 Mar 2024 16:35:38 +0000
Message-ID: <298676.patch.9e8d18334079@nixpkgs.nixlore.dev>
In-Reply-To: <298676@nixpkgs.nixlore.dev>
References: <298676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298676/commits/9e8d1833407984bf48708596d35e6f4dce02880d
X-GitHub-Login: Rusted-Silver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |  1 +
 .../node-packages/node-packages.nix           | 23 +++++++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index f7015177d57b..3ab84f97d72e 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -178,6 +178,7 @@
 , "npm"
 , "npm-merge-driver"
 , "nrm"
+, "ollama"
 , "orval"
 , "parcel"
 , "parsoid"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 9b498be3b7fa..df539e36fb4e 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -87329,6 +87329,29 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+
+  ollama = nodeEnv.buildNodePackage {
+    name = "ollama";
+    packageName = "ollama";
+    version = "0.5.0";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/ollama/-/ollama-0.5.0.tgz";
+      sha512 = "CRtRzsho210EGdK52GrUMohA2pU+7NbgEaBG3DcYeRmvQthDO7E2LHOkLlUUeaYUlNmEd8icbjC02ug9meSYnw==";
+    };
+    dependencies = [
+      sources."whatwg-fetch-3.6.20"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "Ollama Javascript library";
+      homepage = "https://github.com/ollama/ollama-js";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
+
   orval = nodeEnv.buildNodePackage {
     name = "orval";
     packageName = "orval";
