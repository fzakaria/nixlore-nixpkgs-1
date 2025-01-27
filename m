From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/n8n: allow unfree in test
Date: Mon, 27 Jan 2025 17:46:50 +0000
Message-ID: <377365.patch.899829ed14c8@nixpkgs.nixlore.dev>
In-Reply-To: <377365@nixpkgs.nixlore.dev>
References: <377365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377365/commits/899829ed14c8d4309a6552a8eacf63243901e6c3
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/n8n.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/n8n.nix b/nixos/tests/n8n.nix
index 4d6ce0c0b2b7..56ffabaca1ed 100644
--- a/nixos/tests/n8n.nix
+++ b/nixos/tests/n8n.nix
@@ -10,9 +10,17 @@ in
     k900
   ];
 
+  node.pkgsReadOnly = false;
+
   nodes.machine =
-    { pkgs, ... }:
+    { ... }:
     {
+      nixpkgs.config.allowUnfreePredicate =
+        pkg:
+        builtins.elem (lib.getName pkg) [
+          "n8n"
+        ];
+
       services.n8n = {
         enable = true;
         webhookUrl = webhookUrl;
