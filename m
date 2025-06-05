From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/influxdb2: liveness check is broken when listening on 0.0.0.0 with port different from 8086
Date: Thu, 05 Jun 2025 23:44:44 +0000
Message-ID: <414261.c2946988615@nixpkgs.nixlore.dev>
In-Reply-To: <414261@nixpkgs.nixlore.dev>
References: <414261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414261#issuecomment-2946988615
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this work for you?
(Do we have a nix function for parsing host:port tuples?)

```diff
diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
index 3dea70f6b848..403a2ed81bad 100644
--- a/nixos/modules/services/databases/influxdb2.nix
+++ b/nixos/modules/services/databases/influxdb2.nix
@@ -17,7 +17,7 @@ let
     flip
     getExe
     hasAttr
-    hasInfix
+    hasPrefix
     listToAttrs
     literalExpression
     mapAttrsToList
@@ -72,16 +72,18 @@ let
     }
   );
 
-  influxHost = "http://${
-    escapeShellArg (
-      if
-        !hasAttr "http-bind-address" cfg.settings || hasInfix "0.0.0.0" cfg.settings.http-bind-address
-      then
-        "localhost:8086"
-      else
-        cfg.settings.http-bind-address
-    )
-  }";
+  influxHost =
+    let
+      scheme =
+        if hasAttr "tls-cert" cfg.settings && hasAttr "tls-key" cfg.settings then "https" else "http";
+      bind-address =
+        if hasAttr "http-bind-address" cfg.settings then
+          cfg.settings.http-bind-address
+        else
+          "localhost:8086";
+      address = if hasPrefix ":" bind-address then "localhost${bind-address}" else bind-address;
+    in
+    escapeShellArg "${scheme}://${address}";
 
   waitUntilServiceIsReady = pkgs.writeShellScript "wait-until-service-is-ready" ''
     set -euo pipefail

```
