From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.systems.equals` is inefficient
Date: Thu, 03 Jul 2025 13:13:58 +0000
Message-ID: <421579.c3032226653@nixpkgs.nixlore.dev>
In-Reply-To: <421579@nixpkgs.nixlore.dev>
References: <421579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421579#issuecomment-3032226653
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My idea is flawed if we allow platforms to be manually edited without using `elaborate` to re-canonize the modified platform.

If someone applies `// { someAttr = "someOverride"; }` to a platform without passing that modified value to `elaborate` again, then the platform's internal data-only attribute is not modified, and `lib.system.equals` will be unreliable if it tries to compare using it.

This is currently done in the `test_equals_unequal` tests: https://github.com/NixOS/nixpkgs/blob/b7e39ee933a3bf9920341ffbaef594bb44cfe134/lib/tests/systems.nix#L263-L265

Local patches

I was testing with these patches locally. The test fails because `platform.data.foo` is never modified, instead `platform.foo` is modified. Therefore `equals` cannot simply compare a nested attribute.
```diff
diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 6f5be39d29ac..812a0ba1cea0 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -43,7 +43,14 @@ let
   */
   equals =
     let
-      removeFunctions = a: filterAttrs (_: v: !isFunction v) a;
+      removeFunctions =
+        a:
+        a.data or (filterAttrs (_: v: !isFunction v) (
+          builtins.removeAttrs a [
+            "lib"
+            "data"
+          ]
+        ));
     in
     a: b: removeFunctions a == removeFunctions b;
 
@@ -75,15 +82,21 @@ let
 
       # Those two will always be derived from "config", if given, so they should NOT
       # be overridden further down with "// args".
-      args = builtins.removeAttrs allArgs [
-        "parsed"
-        "system"
-      ];
+      #
+      # Additionally, remove internal details such as functions, `data`, & `lib`
+      args = lib.filterAttrs (_: v: !builtins.isFunction v) (
+        builtins.removeAttrs allArgs [
+          "parsed"
+          "system"
+          "data"
+          "lib"
+        ]
+      );
 
       # TODO: deprecate args.rustc in favour of args.rust after 23.05 is EOL.
       rust = args.rust or args.rustc or { };
 
-      final =
+      data =
         {
           # Prefer to parse `config` as it is strictly more informative.
           parsed = parse.mkSystemFromString (args.config or allArgs.system);
@@ -92,29 +105,6 @@ let
           # TODO: This currently can't be losslessly-extracted from `parsed`, for example
           # because of -mingw32.
           config = parse.tripleFromSystem final.parsed;
-          # Determine whether we can execute binaries built for the provided platform.
-          canExecute =
-            platform:
-            final.isAndroid == platform.isAndroid
-            && parse.isCompatible final.parsed.cpu platform.parsed.cpu
-            && final.parsed.kernel == platform.parsed.kernel
-            && (
-              # Only perform this check when cpus have the same type;
-              # assume compatible cpu have all the instructions included
-              final.parsed.cpu == platform.parsed.cpu
-              ->
-                # if both have gcc.arch defined, check whether final can execute the given platform
-                (
-                  (final ? gcc.arch && platform ? gcc.arch)
-                  -> architectures.canExecute final.gcc.arch platform.gcc.arch
-                )
-                # if platform has gcc.arch defined but final doesn't, don't assume it can be executed
-                || (platform ? gcc.arch -> !(final ? gcc.arch))
-            );
-
-          isCompatible =
-            _:
-            throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
           # Derived meta-data
           useLLVM = final.isFreeBSD || final.isOpenBSD;
 
@@ -370,45 +360,6 @@ let
           androidSdkVersion = args.androidSdkVersion or null;
           androidNdkVersion = args.androidNdkVersion or null;
         }
-        // (
-          let
-            selectEmulator =
-              pkgs:
-              let
-                wine = (pkgs.winePackagesFor "wine${toString final.parsed.cpu.bits}").minimal;
-              in
-              # Note: we guarantee that the return value is either `null` or a path
-              # to an emulator program. That is, if an emulator requires additional
-              # arguments, a wrapper should be used.
-              if pkgs.stdenv.hostPlatform.canExecute final then
-                lib.getExe (pkgs.writeShellScriptBin "exec" ''exec "$@"'')
-              else if final.isWindows then
-                "${wine}/bin/wine${optionalString (final.parsed.cpu.bits == 64) "64"}"
-              else if final.isLinux && pkgs.stdenv.hostPlatform.isLinux && final.qemuArch != null then
-                "${pkgs.qemu-user}/bin/qemu-${final.qemuArch}"
-              else if final.isWasi then
-                "${pkgs.wasmtime}/bin/wasmtime"
-              else if final.isMmix then
-                "${pkgs.mmixware}/bin/mmix"
-              else
-                null;
-          in
-          {
-            emulatorAvailable = pkgs: (selectEmulator pkgs) != null;
-
-            # whether final.emulator pkgs.pkgsStatic works
-            staticEmulatorAvailable =
-              pkgs: final.emulatorAvailable pkgs && (final.isLinux || final.isWasi || final.isMmix);
-
-            emulator =
-              pkgs:
-              if (final.emulatorAvailable pkgs) then
-                selectEmulator pkgs
-              else
-                throw "Don't know how to run ${final.config} executables.";
-
-          }
-        )
         // mapAttrs (n: v: v final.parsed) inspect.predicates
         // mapAttrs (n: v: v final.gcc.arch or "default") architectures.predicates
         // args
@@ -563,6 +514,79 @@ let
             GOARM = toString (lib.intersectLists [ (final.parsed.cpu.version or "") ] [ "5" "6" "7" ]);
           };
         };
+
+      functions =
+        {
+          # Determine whether we can execute binaries built for the provided platform.
+          canExecute =
+            platform:
+            final.isAndroid == platform.isAndroid
+            && parse.isCompatible final.parsed.cpu platform.parsed.cpu
+            && final.parsed.kernel == platform.parsed.kernel
+            && (
+              # Only perform this check when cpus have the same type;
+              # assume compatible cpu have all the instructions included
+              final.parsed.cpu == platform.parsed.cpu
+              ->
+                # if both have gcc.arch defined, check whether final can execute the given platform
+                (
+                  (final ? gcc.arch && platform ? gcc.arch)
+                  -> architectures.canExecute final.gcc.arch platform.gcc.arch
+                )
+                # if platform has gcc.arch defined but final doesn't, don't assume it can be executed
+                || (platform ? gcc.arch -> !(final ? gcc.arch))
+            );
+
+          isCompatible =
+            _:
+            throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
+        }
+        // (
+          let
+            selectEmulator =
+              pkgs:
+              let
+                wine = (pkgs.winePackagesFor "wine${toString final.parsed.cpu.bits}").minimal;
+              in
+              # Note: we guarantee that the return value is either `null` or a path
+              # to an emulator program. That is, if an emulator requires additional
+              # arguments, a wrapper should be used.
+              if pkgs.stdenv.hostPlatform.canExecute final then
+                lib.getExe (pkgs.writeShellScriptBin "exec" ''exec "$@"'')
+              else if final.isWindows then
+                "${wine}/bin/wine${optionalString (final.parsed.cpu.bits == 64) "64"}"
+              else if final.isLinux && pkgs.stdenv.hostPlatform.isLinux && final.qemuArch != null then
+                "${pkgs.qemu-user}/bin/qemu-${final.qemuArch}"
+              else if final.isWasi then
+                "${pkgs.wasmtime}/bin/wasmtime"
+              else if final.isMmix then
+                "${pkgs.mmixware}/bin/mmix"
+              else
+                null;
+          in
+          {
+            emulatorAvailable = pkgs: (selectEmulator pkgs) != null;
+
+            # whether final.emulator pkgs.pkgsStatic works
+            staticEmulatorAvailable =
+              pkgs: final.emulatorAvailable pkgs && (final.isLinux || final.isWasi || final.isMmix);
+
+            emulator =
+              pkgs:
+              if (final.emulatorAvailable pkgs) then
+                selectEmulator pkgs
+              else
+                throw "Don't know how to run ${final.config} executables.";
+          }
+        );
+
+      final =
+        data
+        // functions
+        // {
+          inherit data;
+          lib = functions;
+        };
     in
     assert final.useAndroidPrebuilt -> final.isAndroid;
     assert foldl (pass: { assertion, message }: if assertion final then pass else throw message) true (
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 236ee20727e6..e252db63b0a0 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -253,6 +253,46 @@ lib.runTests (
     };
   }
 
+  // (
+    let
+      platform = lib.systems.elaborate "x86_64-linux";
+      partitioned = lib.pipe platform [
+        (lib.flip builtins.removeAttrs [
+          "data"
+          "lib"
+        ])
+        lib.attrsToList
+        (builtins.partition (x: builtins.isFunction x.value))
+        (builtins.mapAttrs (_: builtins.listToAttrs))
+      ];
+      origData = platform.data;
+      topLevelData = partitioned.wrong;
+      origLib = platform.lib;
+      topLevelLib = partitioned.right;
+    in
+    {
+      test_subsets_data_equals = {
+        expr = origData == topLevelData;
+        expected = true;
+      };
+
+      test_subsets_lib_equals = {
+        expr = origLib == topLevelLib;
+        expected = true;
+      };
+
+      test_subsets_lib_names = builtins.mapAttrs (_: builtins.attrNames) {
+        expr = origLib;
+        expected = topLevelLib;
+      };
+
+      test_subsets_data_names = builtins.mapAttrs (_: builtins.attrNames) {
+        expr = origData;
+        expected = topLevelData;
+      };
+    }
+  )
+
   # Generate test cases to assert that a change in any non-function attribute makes a platform unequal
   //
     lib.concatMapAttrs
@@ -276,6 +316,10 @@ lib.runTests (
                 emulatorAvailable = null;
                 staticEmulatorAvailable = null;
                 isCompatible = null;
+
+                # These attrs aren't detectable because lib.systems.equals explicitly ignores them
+                lib = null;
+                data = null;
               } ? ${platformAttrName};
           };
 
```
