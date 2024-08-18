From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] nixos/open-webui: add example in options
Date: Sun, 18 Aug 2024 17:17:28 +0000
Message-ID: <335646.patch.d350ef8f505b@nixpkgs.nixlore.dev>
In-Reply-To: <335646@nixpkgs.nixlore.dev>
References: <335646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335646/commits/d350ef8f505be3e99eaaabe7f72c41aa944b5ec6
X-GitHub-Login: aymanbagabas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5664bb78991bffa5f86ad951ebbe95dd414b7c32)
---
 nixos/modules/services/misc/open-webui.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
index fad81fb1ee2a..636e4b7e66f4 100644
--- a/nixos/modules/services/misc/open-webui.nix
+++ b/nixos/modules/services/misc/open-webui.nix
@@ -18,12 +18,14 @@ in
       stateDir = lib.mkOption {
         type = types.path;
         default = "/var/lib/open-webui";
+        example = "/home/foo";
         description = "State directory of Open-WebUI.";
       };
 
       host = lib.mkOption {
         type = types.str;
         default = "localhost";
+        example = "0.0.0.0";
         description = ''
           The host address which the Open-WebUI server HTTP interface listens to.
         '';
@@ -32,6 +34,7 @@ in
       port = lib.mkOption {
         type = types.port;
         default = 8080;
+        example = 11111;
         description = ''
           Which port the Open-WebUI server listens to.
         '';
@@ -42,7 +45,7 @@ in
         default = { };
         example = ''
           {
-            OLLAMA_API_BASE_URL = "http://localhost:11434";
+            OLLAMA_API_BASE_URL = "http://127.0.0.1:11434";
             # Disable authentication
             WEBUI_AUTH = "False";
           }
