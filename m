From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] teleport_15: 15.4.26 -> 15.4.29
Date: Thu, 20 Feb 2025 13:25:31 +0000
Message-ID: <383650.patch.8d62b09309be@nixpkgs.nixlore.dev>
In-Reply-To: <383650@nixpkgs.nixlore.dev>
References: <383650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383650/commits/8d62b09309bee7d119508190e4f712041265a5d6
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/15/default.nix | 10 +++++-----
 pkgs/servers/teleport/default.nix    |  8 ++++----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/teleport/15/default.nix b/pkgs/servers/teleport/15/default.nix
index ee8ca7e8494b..63808b336425 100644
--- a/pkgs/servers/teleport/15/default.nix
+++ b/pkgs/servers/teleport/15/default.nix
@@ -2,10 +2,10 @@ args:
 import ../generic.nix (
   args
   // {
-    version = "15.4.26";
-    hash = "sha256-LxMwCI/8otH32bRJvz9p1zWw4QzF/wrqeboZ6B3aw9o=";
-    vendorHash = "sha256-VG9b1M3zdtRXY3eCFC7izejSSs4nTjtR9/wOc36PFnA=";
-    yarnHash = "sha256-kmjY7KQfSzmlNS7ZK25YItZct/Tg7CWKfoRfubFBGlY=";
-    cargoHash = "sha256-IQi11Hpavj4pImwjxU6uoHQ+vjwc/++NuWXREcIKH3s=";
+    version = "15.4.29";
+    hash = "sha256-FL7u7icwTS8V7ZodKjN/9vRTzXgJ0MCRgAz23eA+kfA=";
+    vendorHash = "sha256-LL18GI5w9kJdBJf2al9rK3dBwib2mLG/deZgSsmZv0U=";
+    yarnHash = "sha256-63JX0rAMyZA58CdaqHlTXlL7npvKcYnhVIh1NaJEmBk=";
+    cargoHash = "sha256-2lIhtIWl26xoH7XxhPEmG/2FpfwgTC7kmahCim1W4To=";
   }
 )
diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
index 980beffcb52f..c51063380e90 100644
--- a/pkgs/servers/teleport/default.nix
+++ b/pkgs/servers/teleport/default.nix
@@ -1,9 +1,9 @@
 {
   callPackages,
   lib,
-  wasm-bindgen-cli_0_2_92,
   wasm-bindgen-cli_0_2_95,
   buildGo122Module,
+  wasm-bindgen-cli_0_2_100,
   buildGo123Module,
   ...
 }@args:
@@ -13,8 +13,8 @@ let
     teleport_15 = import ./15 (
       args
       // {
-        wasm-bindgen-cli = wasm-bindgen-cli_0_2_92;
-        buildGoModule = buildGo122Module;
+        wasm-bindgen-cli = wasm-bindgen-cli_0_2_100;
+        buildGoModule = buildGo123Module;
       }
     );
     teleport_16 = import ./16 (
@@ -39,9 +39,9 @@ in
 callPackages f' (
   builtins.removeAttrs args [
     "callPackages"
-    "wasm-bindgen-cli_0_2_92"
     "wasm-bindgen-cli_0_2_95"
     "buildGo122Module"
+    "wasm-bindgen-cli_0_2_100"
     "buildGo123Module"
   ]
 )
