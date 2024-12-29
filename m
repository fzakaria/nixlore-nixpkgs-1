From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/47] nixos/services.chatgpt-retrieval-plugin: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:23 +0000
Message-ID: <369234.patch.047b9722a2c1@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/047b9722a2c14ccee028e07d6a4367dffee140a0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/chatgpt-retrieval-plugin.nix     | 33 +++++++++----------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/web-apps/chatgpt-retrieval-plugin.nix b/nixos/modules/services/web-apps/chatgpt-retrieval-plugin.nix
index dba076436df7..dad634caedd0 100644
--- a/nixos/modules/services/web-apps/chatgpt-retrieval-plugin.nix
+++ b/nixos/modules/services/web-apps/chatgpt-retrieval-plugin.nix
@@ -4,31 +4,28 @@
   lib,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.chatgpt-retrieval-plugin;
 in
 {
   options.services.chatgpt-retrieval-plugin = {
-    enable = mkEnableOption "chatgpt-retrieval-plugin service";
+    enable = lib.mkEnableOption "chatgpt-retrieval-plugin service";
 
-    port = mkOption {
-      type = types.port;
+    port = lib.mkOption {
+      type = lib.types.port;
       default = 8080;
       description = "Port the chatgpt-retrieval-plugin service listens on.";
     };
 
-    host = mkOption {
-      type = types.str;
+    host = lib.mkOption {
+      type = lib.types.str;
       default = "127.0.0.1";
       example = "0.0.0.0";
       description = "The hostname or IP address for chatgpt-retrieval-plugin to bind to.";
     };
 
-    bearerTokenPath = mkOption {
-      type = types.path;
+    bearerTokenPath = lib.mkOption {
+      type = lib.types.path;
       description = ''
         Path to the secret bearer token used for the http api authentication.
       '';
@@ -36,8 +33,8 @@ in
       example = "config.age.secrets.CHATGPT_RETRIEVAL_PLUGIN_BEARER_TOKEN.path";
     };
 
-    openaiApiKeyPath = mkOption {
-      type = types.path;
+    openaiApiKeyPath = lib.mkOption {
+      type = lib.types.path;
       description = ''
         Path to the secret openai api key used for embeddings.
       '';
@@ -45,8 +42,8 @@ in
       example = "config.age.secrets.CHATGPT_RETRIEVAL_PLUGIN_OPENAI_API_KEY.path";
     };
 
-    datastore = mkOption {
-      type = types.enum [
+    datastore = lib.mkOption {
+      type = lib.types.enum [
         "pinecone"
         "weaviate"
         "zilliz"
@@ -58,8 +55,8 @@ in
       description = "This specifies the vector database provider you want to use to store and query embeddings.";
     };
 
-    qdrantCollection = mkOption {
-      type = types.str;
+    qdrantCollection = lib.mkOption {
+      type = lib.types.str;
       description = ''
         name of the qdrant collection used to store documents.
       '';
@@ -67,7 +64,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     assertions = [
       {
@@ -106,7 +103,7 @@ in
 
       environment = {
         DATASTORE = cfg.datastore;
-        QDRANT_COLLECTION = mkIf (cfg.datastore == "qdrant") cfg.qdrantCollection;
+        QDRANT_COLLECTION = lib.mkIf (cfg.datastore == "qdrant") cfg.qdrantCollection;
       };
     };
 
