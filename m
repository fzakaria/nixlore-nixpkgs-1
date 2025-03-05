From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] teleport_16: 16.4.14 -> 16.4.16
Date: Wed, 05 Mar 2025 17:13:24 +0000
Message-ID: <387339.patch.f27d8fa47e9f@nixpkgs.nixlore.dev>
In-Reply-To: <387339@nixpkgs.nixlore.dev>
References: <387339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387339/commits/f27d8fa47e9f9f66783ccddf9df59b14ce6209de
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2c8f17bd418c0f14016a8b44753ba6ab9fe6c663)
---
 pkgs/servers/teleport/16/default.nix | 10 +++++-----
 pkgs/servers/teleport/default.nix    |  4 +---
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/teleport/16/default.nix b/pkgs/servers/teleport/16/default.nix
index b73f0b522737..bd6984998ab5 100644
--- a/pkgs/servers/teleport/16/default.nix
+++ b/pkgs/servers/teleport/16/default.nix
@@ -2,11 +2,11 @@
 import ../generic.nix (
   args
   // {
-    version = "16.4.14";
-    hash = "sha256-9X4PLN5y1pJMNGL7o+NR/b3yUYch/VVEMmGmWbEO1CA=";
-    vendorHash = "sha256-nJdtllxjem+EA77Sb1XKmrAaWh/8WrL3AuvVxgBRkxI=";
-    pnpmHash = "sha256-+eOfGS9m3c9i7ccOS8q6KM0IrBIJZKlxx7h3qqxTJHE=";
-    cargoHash = "sha256-6JYSW65ou8iC4/7AJVZ9+vpItxpJtaGFA4Nm3fgyHIs=";
+    version = "16.4.16";
+    hash = "sha256-0nag5T+qv00uA//N9ZDuCqarCfXYn76Ycxd97FfILpE=";
+    vendorHash = "sha256-5fSMbmvnbJ4zQuTBsmN/Ym3syn819hRmxv0aRzDnRFU=";
+    pnpmHash = "sha256-OpCUYn69UNs6cplM74oNO4hQ5wiYBbjqGN3bJfbrsqk=";
+    cargoHash = "sha256-oavJSszi6uWfUIzD+wRZL3wAFgmPvFwGeNHZexOlup4=";
 
     # wasm-bindgen-cli version must match the version of wasm-bindgen in Cargo.lock
     wasm-bindgen-cli = wasm-bindgen-cli.override {
diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
index 5b768d023a43..704f5279923d 100644
--- a/pkgs/servers/teleport/default.nix
+++ b/pkgs/servers/teleport/default.nix
@@ -1,7 +1,6 @@
 {
   callPackages,
   lib,
-  buildGo122Module,
   buildGo123Module,
   ...
 }@args:
@@ -17,7 +16,7 @@ let
     teleport_16 = import ./16 (
       args
       // {
-        buildGoModule = buildGo122Module;
+        buildGoModule = buildGo123Module;
       }
     );
     teleport = teleport_16;
@@ -34,7 +33,6 @@ in
 callPackages f' (
   builtins.removeAttrs args [
     "callPackages"
-    "buildGo122Module"
     "buildGo123Module"
   ]
 )
