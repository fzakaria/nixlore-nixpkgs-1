From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.@shopify/cli: drop
Date: Thu, 13 Mar 2025 04:11:10 +0000
Message-ID: <389429.patch.117762e67137@nixpkgs.nixlore.dev>
In-Reply-To: <389429@nixpkgs.nixlore.dev>
References: <389429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389429/commits/117762e671374c2bc0371d0de4c96bf398cc7a65
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build with

    Error: Failed to install package "@esbuild/linux-x64"
---
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 22 -------------------
 3 files changed, 1 insertion(+), 23 deletions(-)

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 2df1c8305943..33d26fb61803 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -49,6 +49,7 @@ mapAliases {
   "@mermaid-js/mermaid-cli" = pkgs.mermaid-cli; # added 2023-10-01
   "@nerdwallet/shepherd" = pkgs.shepherd; # added 2023-09-30
   "@nestjs/cli" = pkgs.nest-cli; # Added 2023-05-06
+  "@shopify/cli" = throw "@shopify/cli has been removed because it was broken"; # added 2025-03-12
   "@tailwindcss/language-server" = pkgs.tailwindcss-language-server; # added 2024-01-22
   "@volar/vue-language-server" = pkgs.vue-language-server; # added 2024-06-15
   "@vue/language-server" = pkgs.vue-language-server; # added 2024-06-15
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 561d836fcb38..e42ea0cea8d3 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -4,7 +4,6 @@
 , "@babel/cli"
 , "@commitlint/cli"
 , "@microsoft/rush"
-, "@shopify/cli"
 , "@tailwindcss/aspect-ratio"
 , "@tailwindcss/forms"
 , "@tailwindcss/line-clamp"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 4c558672a62a..09a396d15c74 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -47851,28 +47851,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  "@shopify/cli" = nodeEnv.buildNodePackage {
-    name = "_at_shopify_slash_cli";
-    packageName = "@shopify/cli";
-    version = "3.75.4";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/@shopify/cli/-/cli-3.75.4.tgz";
-      sha512 = "4+jcMOZiw6Nsm3007liTKA2inI9LwgM1HljCpLhT9aFMZZ+qqF1tbixBL08hbc1C44AuKsYuQtCrY531PBEIrA==";
-    };
-    dependencies = [
-      sources."@ast-grep/napi-0.33.0"
-      sources."esbuild-0.24.2"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "A CLI tool to build for the Shopify platform";
-      homepage = "https://github.com/shopify/cli#readme";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   "@tailwindcss/aspect-ratio" = nodeEnv.buildNodePackage {
     name = "_at_tailwindcss_slash_aspect-ratio";
     packageName = "@tailwindcss/aspect-ratio";
