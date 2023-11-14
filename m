From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodePackages.node-pty: init at 1.0.0
Date: Tue, 14 Nov 2023 20:38:07 +0000
Message-ID: <267525.patch.21076d4b5551@nixpkgs.nixlore.dev>
In-Reply-To: <267525@nixpkgs.nixlore.dev>
References: <267525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267525/commits/21076d4b5551d62264f29e6fa07b5be2d7519b6e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |  1 +
 .../node-packages/node-packages.nix           | 21 +++++++++++++++++++
 pkgs/development/node-packages/overrides.nix  |  4 ++++
 3 files changed, 26 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 471b37c30bf0..cd8015f06155 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -175,6 +175,7 @@
 , "node-gyp"
 , "node-gyp-build"
 , "node-pre-gyp"
+, "node-pty"
 , "node-red"
 , "node2nix"
 , "nodemon"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 168d6b0c3c2a..6a22087543bd 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -87527,6 +87527,27 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  node-pty = nodeEnv.buildNodePackage {
+    name = "node-pty";
+    packageName = "node-pty";
+    version = "1.0.0";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/node-pty/-/node-pty-1.0.0.tgz";
+      sha512 = "wtBMWWS7dFZm/VgqElrTvtfMq4GzJ6+edFI0Y0zyzygUSZMgZdraDUMUhCIvkjhJjme15qWmbyJbtAx4ot4uZA==";
+    };
+    dependencies = [
+      sources."nan-2.18.0"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "Fork pseudoterminals in Node.JS";
+      homepage = "https://github.com/microsoft/node-pty";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   node-red = nodeEnv.buildNodePackage {
     name = "node-red";
     packageName = "node-red";
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 26b1d43c256e..db62b97fd232 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -179,6 +179,10 @@ final: prev: {
     '';
   };
 
+  node-pty = prev.node-pty.override {
+    buildInputs = [ final.node-gyp-build ];
+  };
+
   node-red = prev.node-red.override {
     buildInputs = [ final.node-pre-gyp ];
   };
