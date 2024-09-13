From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option addMimeTypes
Date: Fri, 13 Sep 2024 09:27:05 +0000
Message-ID: <341414.c2348477109@nixpkgs.nixlore.dev>
In-Reply-To: <341414@nixpkgs.nixlore.dev>
References: <341414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341414#issuecomment-2348477109
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow this variant?
```diff
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index f523833e5b66..5b425c147b6d 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -128,6 +128,10 @@ let
     }
   ''));

+  addMimeTypeConfig = lib.concatLines (flip mapAttrsToList cfg.addMimeTypes (addMimeType: extensions: ''
+    ${addMimeType} ${concatStringsSep " " extensions};
+  ''));
+
   mimeTypeConfig = lib.concatLines (flip mapAttrsToList cfg.mimeTypes (mimeType: extensions: ''
     ${mimeType} ${concatStringsSep " " extensions};
   ''));
@@ -136,7 +140,10 @@ let
       # Load mime types.
       default_type application/octet-stream;
       ${optionalString (cfg.mimeTypes == {}) "include ${cfg.defaultMimeTypes};"}
-      ${optionalString (cfg.mimeTypes != {}) "types {\n${mimeTypeConfig}\n}"}
+      ${optionalString (cfg.mimeTypes != {} || cfg.addMimeTypes != {}) "types {\n"}
+      ${optionalString (cfg.addMimeTypes != {} && cfg.mimeTypes == {}) "${addMimeTypeConfig}"}
+      ${optionalString (cfg.mimeTypes != {}) "${mimeTypeConfig}"}
+      ${optionalString (cfg.mimeTypes != {} || cfg.addMimeTypes != {}) "\n}"}
       # When recommendedOptimisation is disabled nginx fails to start because the mailmap mime.types database
       # contains 1026 entries and the default is only 1024. Setting to a higher number to remove the need to
       # overwrite it because nginx does not allow duplicated settings.
@@ -646,6 +653,19 @@ in
         '';
       };

+      addMimeTypes = mkOption {
+        type = with types; submodule {
+          freeformType = types.attrsOf (types.listOf str);
+        };
+        default = {};
+        example = literalExpression ''
+          "model/stl" = [ "stl" ];
+        '';
+        description = ''
+          Enabling custom mime types to an existing list {option}`services.nginx.defaultMimeTypes`.
+        '';
+      };
+
       mimeTypes = mkOption {
         type = with types; submodule {
           freeformType = types.attrsOf (types.listOf str);

```
