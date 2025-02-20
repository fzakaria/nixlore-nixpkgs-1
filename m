From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] teleport_16: 16.4.14 -> 16.4.16
Date: Thu, 20 Feb 2025 13:25:32 +0000
Message-ID: <383650.patch.2c8f17bd418c@nixpkgs.nixlore.dev>
In-Reply-To: <383650@nixpkgs.nixlore.dev>
References: <383650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383650/commits/2c8f17bd418c0f14016a8b44753ba6ab9fe6c663
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/16/default.nix | 10 +++++-----
 pkgs/servers/teleport/default.nix    |  4 +---
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/teleport/16/default.nix b/pkgs/servers/teleport/16/default.nix
index 962f08efe150..36582f4ba02b 100644
--- a/pkgs/servers/teleport/16/default.nix
+++ b/pkgs/servers/teleport/16/default.nix
@@ -2,10 +2,10 @@ args:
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
   }
 )
diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
index c51063380e90..afa1a4b757b3 100644
--- a/pkgs/servers/teleport/default.nix
+++ b/pkgs/servers/teleport/default.nix
@@ -2,7 +2,6 @@
   callPackages,
   lib,
   wasm-bindgen-cli_0_2_95,
-  buildGo122Module,
   wasm-bindgen-cli_0_2_100,
   buildGo123Module,
   ...
@@ -21,7 +20,7 @@ let
       args
       // {
         wasm-bindgen-cli = wasm-bindgen-cli_0_2_95;
-        buildGoModule = buildGo122Module;
+        buildGoModule = buildGo123Module;
       }
     );
     teleport = teleport_16;
@@ -40,7 +39,6 @@ callPackages f' (
   builtins.removeAttrs args [
     "callPackages"
     "wasm-bindgen-cli_0_2_95"
-    "buildGo122Module"
     "wasm-bindgen-cli_0_2_100"
     "buildGo123Module"
   ]
