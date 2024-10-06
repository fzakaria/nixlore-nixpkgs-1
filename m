From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] searxng: 0-unstable-2025-07-08 -> 0-unstable-2025-07-16
Date: Sun, 06 Oct 2024 02:01:25 +0000
Message-ID: <346777.patch.11ba4eb03ea6@nixpkgs.nixlore.dev>
In-Reply-To: <346777@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777/commits/11ba4eb03ea677de1352aac599c60eca90b1b76d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/searx.nix | 19 +++++----
 nixos/tests/searx.nix                       | 39 ++++++++++--------
 pkgs/by-name/se/searxng/package.nix         | 44 +++++----------------
 3 files changed, 44 insertions(+), 58 deletions(-)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index 92a43dd6f46b..e7a10bfffaba 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -48,11 +48,6 @@ let
     };
 in
 {
-  imports = [
-    (mkRenamedOptionModule [ "services" "searx" "configFile" ] [ "services" "searx" "settingsFile" ])
-    (mkRenamedOptionModule [ "services" "searx" "runInUwsgi" ] [ "services" "searx" "configureUwsgi" ])
-  ];
-
   options = {
     services.searx = {
       enable = mkOption {
@@ -89,7 +84,12 @@ in
       };
 
       settings = mkOption {
-        type = types.attrsOf settingType;
+        type = types.submodule {
+          freeformType = settingType;
+          imports = [
+            (mkRenamedOptionModule [ "redis" ] [ "valkey" ])
+          ];
+        };
         default = { };
         example = literalExpression ''
           {
@@ -231,6 +231,11 @@ in
     };
   };
 
+  imports = [
+    (mkRenamedOptionModule [ "services" "searx" "configFile" ] [ "services" "searx" "settingsFile" ])
+    (mkRenamedOptionModule [ "services" "searx" "runInUwsgi" ] [ "services" "searx" "configureUwsgi" ])
+  ];
+
   config = mkIf cfg.enable {
     environment = {
       etc = {
@@ -277,7 +282,6 @@ in
         settings = {
           # merge NixOS settings with defaults settings.yml
           use_default_settings = mkDefault true;
-          redis.url = lib.mkIf cfg.redisCreateLocally "unix://${config.services.redis.servers.searx.unixSocket}";
           server.base_url = lib.mkIf cfg.configureNginx "http${
             lib.optionalString (lib.any lib.id (
               with config.services.nginx.virtualHosts."${cfg.domain}";
@@ -289,6 +293,7 @@ in
             )) "s"
           }://${cfg.domain}/";
           ui.static_use_hash = true;
+          valkey.url = lib.mkIf cfg.redisCreateLocally "unix://${config.services.redis.servers.searx.unixSocket}";
         };
       };
 
diff --git a/nixos/tests/searx.nix b/nixos/tests/searx.nix
index 80fe82159500..f4421f16237c 100644
--- a/nixos/tests/searx.nix
+++ b/nixos/tests/searx.nix
@@ -17,22 +17,25 @@
           SEARX_SECRET_KEY = somesecret
         '';
 
-        settings.server = {
-          port = "8080";
-          bind_address = "0.0.0.0";
-          secret_key = "@SEARX_SECRET_KEY@";
+        settings = {
+          engines = [
+            {
+              name = "wolframalpha";
+              api_key = "@WOLFRAM_API_KEY@";
+              engine = "wolframalpha_api";
+            }
+            {
+              name = "startpage";
+              shortcut = "start";
+            }
+          ];
+          plugins = { };
+          server = {
+            port = "8080";
+            bind_address = "0.0.0.0";
+            secret_key = "@SEARX_SECRET_KEY@";
+          };
         };
-        settings.engines = [
-          {
-            name = "wolframalpha";
-            api_key = "@WOLFRAM_API_KEY@";
-            engine = "wolframalpha_api";
-          }
-          {
-            name = "startpage";
-            shortcut = "start";
-          }
-        ];
       };
 
     };
@@ -43,8 +46,10 @@
     {
       services.searx = {
         enable = true;
-        # searx refuses to run if unchanged
-        settings.server.secret_key = "somesecret";
+        settings = {
+          plugins = { };
+          server.secret_key = "somesecret";
+        };
 
         configureNginx = true;
         domain = "localhost";
diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index ea1af5f85b13..26ba1dc68bfc 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -7,45 +7,20 @@
 }:
 let
   python = python3.override {
-    packageOverrides = final: prev: {
-      httpx = prev.httpx.overridePythonAttrs (old: rec {
-        version = "0.27.2";
-        src = old.src.override {
-          tag = version;
-          hash = "sha256-N0ztVA/KMui9kKIovmOfNTwwrdvSimmNkSvvC+3gpck=";
-        };
-      });
-
-      httpx-socks = prev.httpx-socks.overridePythonAttrs (old: rec {
-        version = "0.9.2";
-        src = old.src.override {
-          tag = "v${version}";
-          hash = "sha256-PUiciSuDCO4r49st6ye5xPLCyvYMKfZY+yHAkp5j3ZI=";
-        };
-      });
-
-      starlette = prev.starlette.overridePythonAttrs (old: {
-        disabledTests = old.disabledTests or [ ] ++ [
-          # fails in assertion with spacing issue
-          "test_request_body"
-          "test_request_stream"
-          "test_wsgi_post"
-        ];
-      });
-    };
+    packageOverrides = final: prev: { };
   };
 in
 python.pkgs.toPythonModule (
   python.pkgs.buildPythonApplication rec {
     pname = "searxng";
-    version = "0-unstable-2025-07-08";
+    version = "0-unstable-2025-07-16";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "searxng";
       repo = "searxng";
-      rev = "bd593d0bad2189f57657bbcfa2c5e86f795c680e";
-      hash = "sha256-vNI66OKA8LPXqc2mt8lm4iKS6njRLQhjzcykCQyPJsk=";
+      rev = "62fac1c6a9db94682f8ef686f0424a482663b288";
+      hash = "sha256-3Ma16EdQdqnXyz+ipH5qq9TF0+DwpNU2kq2RTgK5b/A=";
     };
 
     postPatch = ''
@@ -77,23 +52,24 @@ python.pkgs.toPythonModule (
         babel
         brotli
         certifi
+        cryptography
         fasttext-predict
         flask
         flask-babel
+        httpx
+        httpx-socks
         isodate
         jinja2
         lxml
+        markdown-it-py
         msgspec
         pygments
         python-dateutil
         pyyaml
-        redis
+        setproctitle
         typer
         uvloop
-        setproctitle
-        httpx
-        httpx-socks
-        markdown-it-py
+        valkey
       ]
       ++ httpx.optional-dependencies.http2
       ++ httpx-socks.optional-dependencies.asyncio;
