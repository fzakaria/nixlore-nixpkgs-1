From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 11.6.0+security-01 -> 12.0.0
Date: Wed, 07 May 2025 22:38:52 +0000
Message-ID: <404897.rc2078587162@nixpkgs.nixlore.dev>
In-Reply-To: <404897.patch.77a41a7dd8cf@nixpkgs.nixlore.dev>
References: <404897@nixpkgs.nixlore.dev> <404897.patch.77a41a7dd8cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404897#discussion_r2078587162
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -164,4 +164,24 @@ buildGoModule rec {
> [...]
> +            let
> +              yarnSetupHook = lib.getName yarn-berry_4.yarnBerryConfigHook;
> +            in
> +            builtins.filter (x: lib.getName x != yarnSetupHook) nativeBuildInputs;
> +        }
> +      );
> +    }
> +  )

Note that we have `overrideModAttrs` for using `.overrideAttrs` on the `goModules` derivation:

```diff
diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index b441cb395bc3..a4f37e040a03 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -42,7 +42,7 @@ let
       --replace-fail "GO_VERSION = 1.24.2" "GO_VERSION = 1.24.2"
   '';
 in
-(buildGoModule rec {
+buildGoModule rec {
   pname = "grafana";
   version = "12.0.0";
 
@@ -93,6 +93,18 @@ in
     yarn-berry_4.yarnBerryConfigHook
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild.xcbuild ];
 
+  # We have to remove this setupHook, otherwise it also runs in the `goModules`
+  # derivation and fails because `offlineCache` is missing there.
+  overrideModAttrs = (
+    old: {
+      nativeBuildInputs =
+        let
+          yarnSetupHook = lib.getName yarn-berry_4.yarnBerryConfigHook;
+        in
+        builtins.filter (x: lib.getName x != yarnSetupHook) old.nativeBuildInputs;
+    }
+  );
+
   postConfigure = ''
     # Generate DI code that's required to compile the package.
     # From https://github.com/grafana/grafana/blob/v8.2.3/Makefile#L33-L35
@@ -164,24 +176,4 @@ in
     ];
     mainProgram = "grafana-server";
   };
-}).overrideAttrs
-  (
-    { goModules, ... }:
-    {
-      goModules = goModules.overrideAttrs (
-        {
-          nativeBuildInputs ? [ ],
-          ...
-        }:
-        {
-          # We have to remove this setupHook, otherwise it also runs in the `goModules`
-          # derivation and fails because `offlineCache` is missing there.
-          nativeBuildInputs =
-            let
-              yarnSetupHook = lib.getName yarn-berry_4.yarnBerryConfigHook;
-            in
-            builtins.filter (x: lib.getName x != yarnSetupHook) nativeBuildInputs;
-        }
-      );
-    }
-  )
+}
```

Or alternatively, resolving the `let in` and using `lib` instead of `builtins`:

```diff
diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index b441cb395bc3..9b29d1dfc26b 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -42,7 +42,7 @@ let
       --replace-fail "GO_VERSION = 1.24.2" "GO_VERSION = 1.24.2"
   '';
 in
-(buildGoModule rec {
+buildGoModule rec {
   pname = "grafana";
   version = "12.0.0";
 
@@ -93,6 +93,16 @@ in
     yarn-berry_4.yarnBerryConfigHook
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild.xcbuild ];
 
+  # We have to remove this setupHook, otherwise it also runs in the `goModules`
+  # derivation and fails because `offlineCache` is missing there.
+  overrideModAttrs = (
+    old: {
+      nativeBuildInputs = lib.filter (
+        x: lib.getName x != (lib.getName yarn-berry_4.yarnBerryConfigHook)
+      ) old.nativeBuildInputs;
+    }
+  );
+
   postConfigure = ''
     # Generate DI code that's required to compile the package.
     # From https://github.com/grafana/grafana/blob/v8.2.3/Makefile#L33-L35
@@ -164,24 +174,4 @@ in
     ];
     mainProgram = "grafana-server";
   };
-}).overrideAttrs
-  (
-    { goModules, ... }:
-    {
-      goModules = goModules.overrideAttrs (
-        {
-          nativeBuildInputs ? [ ],
-          ...
-        }:
-        {
-          # We have to remove this setupHook, otherwise it also runs in the `goModules`
-          # derivation and fails because `offlineCache` is missing there.
-          nativeBuildInputs =
-            let
-              yarnSetupHook = lib.getName yarn-berry_4.yarnBerryConfigHook;
-            in
-            builtins.filter (x: lib.getName x != yarnSetupHook) nativeBuildInputs;
-        }
-      );
-    }
-  )
+}
```
