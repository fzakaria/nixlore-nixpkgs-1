From: "Jan Kremer" <mail@jankremer.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodePackages.prettier-plugin-go-template: add package
Date: Fri, 05 Jul 2024 10:41:54 +0000
Message-ID: <324782.patch.c0d4a4ad3903@nixpkgs.nixlore.dev>
In-Reply-To: <324782@nixpkgs.nixlore.dev>
References: <324782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324782/commits/c0d4a4ad39036013b8ed9b4115e9fd6c193c7055
X-GitHub-Login: jukremer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |  1 +
 .../node-packages/node-packages.nix           | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 8ddaa4b2619e..64ab00431392 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -176,6 +176,7 @@
 , "postcss-cli"
 , "prebuild-install"
 , "prettier"
+, "prettier-plugin-go-template"
 , "prettier-plugin-toml"
 , "prisma"
 , "@prisma/language-server"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index c6355f598487..60f84e277d05 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -85051,6 +85051,28 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  prettier-plugin-go-template = nodeEnv.buildNodePackage {
+    name = "prettier-plugin-go-template";
+    packageName = "prettier-plugin-go-template";
+    version = "0.0.15";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/prettier-plugin-go-template/-/prettier-plugin-go-template-0.0.15.tgz";
+      sha512 = "WqU92E1NokWYNZ9mLE6ijoRg6LtIGdLMePt2C7UBDjXeDH9okcRI3zRqtnWR4s5AloiqyvZ66jNBAa9tmRY5EQ==";
+    };
+    dependencies = [
+      sources."prettier-3.3.2"
+      sources."ulid-2.3.0"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "Prettier plugin for formatting Go & GoHugo templates.";
+      homepage = "https://github.com/NiklasPor/prettier-plugin-go-template#readme";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   prettier-plugin-toml = nodeEnv.buildNodePackage {
     name = "prettier-plugin-toml";
     packageName = "prettier-plugin-toml";
