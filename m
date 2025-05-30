From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gysmo: init at 0.2.0
Date: Fri, 30 May 2025 17:18:22 +0000
Message-ID: <404903.r2881949541@nixpkgs.nixlore.dev>
In-Reply-To: <404903@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903#pullrequestreview-2881949541
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

On tests, they fail due to hardcoded paths.
```shellsession
FAIL
FAIL    gysmo/src/tests 1.031s
FAIL
note: keeping build directory '/tmp/nix-build-gysmo-0.2.0.drv-0/build'
error: builder for '/nix/store/d89rvpssfz8dqia5q2gxd0xkiix1y57n-gysmo-0.2.0.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/wg4x4z51id0d2xkvpz7wa0y6bx9x0l1l-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./src
       > Building subPackage ./src/pkg
       > Building subPackage ./src/tests
       > gysmo/src/tests: no non-test Go files in /build/source/src/tests
       > Running phase: checkPhase
       > --- FAIL: TestLoadConfig (0.00s)
       >     config_loader_test.go:47: Expected no error, but got error ensuring config files exist: open /homeless-shelter/.config/gysmo/config/config.json: no such file or directory
       > --- FAIL: TestGetGPUInfo (0.00s)
       >     sysinfo_test.go:192: Expected GPU info to be 'NVIDIA GeForce GTX 1050', got 'Not Found'
       > --- FAIL: TestGetGPUUsage (0.00s)
       >     sysinfo_test.go:209: Failed to parse GPU usage: strconv.ParseFloat: parsing "Not Found": invalid syntax
       > --- FAIL: TestGetResolution (0.00s)
       >     sysinfo_test.go:239: Expected resolution to match format 'yyyyyxyyyyy', got 'Not Found'
       > --- FAIL: TestIsCommandAvailable (0.00s)
       >     utils_test.go:101: Expected command to be available, but it was not
       > FAIL
       > FAIL  gysmo/src/tests 1.031s
       > FAIL
       For full logs, run:
         nix log /nix/store/d89rvpssfz8dqia5q2gxd0xkiix1y57n-gysmo-0.2.0.drv

Compilation exited abnormally with code 1 at Fri May 30 12:46:53, duration 38.4 s
```

The output is mangled: (resource files like `ascii` and `config` should be under `"$out"/share/gysmo/`).
```shellsession
result
├── ascii
│   ├── gysmo
│   ├── gysmo2
│   ├── gysmo3
│   ├── gysmo4
│   ├── gysmo5
│   └── linux
├── bin
│   └── gysmo
└── config
    ├── config-full.json
    ├── config.json
    └── schema
        └── config_schema.json
```


The Go module shouldn't have to rely on overwritten build and install scripts like these. The upstream build system should be modified so that custom build and install phases aren't required to be set.
```nix
  buildPhase = ''
    runHook preBuild
    export GOCACHE=$TMPDIR/go-build
    export HOME=$TMPDIR/home
    go build -mod=vendor -o gysmo src/main.go
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    cp gysmo $out/bin/
    cp -r src/ascii $out/
    cp -r src/config $out/
    runHook postInstall
  '';
  ```

This is what it looks like without overridden phases

```shellsession
result
└── bin
    └── src
```

Meta attributes no longer should use `with lib;` also, a `mainProgram` can also be specified.
```patch
diff --git a/pkgs/by-name/gy/gysmo/package.nix b/pkgs/by-name/gy/gysmo/package.nix
index 0fa0a69ed00c..e295a3bc9167 100644
--- a/pkgs/by-name/gy/gysmo/package.nix
+++ b/pkgs/by-name/gy/gysmo/package.nix
@@ -34,12 +34,13 @@ buildGoModule (finalAttrs: {
     runHook postInstall
   '';

-  meta = with lib; {
+  meta = {
     description = "Display system information with a focus on customization and aesthetics";
-    changelog = "https://github.com/grosheth/gysmo/blob/v${finalAttrs.version}/CHANGELOG.md";
     homepage = "https://github.com/grosheth/gysmo";
-    license = licenses.mit;
-    maintainers = with maintainers; [ grosheth ];
-    platforms = platforms.linux;
+    changelog = "https://github.com/grosheth/gysmo/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ grosheth ];
+    mainProgram = "gysmo";
+    platforms = lib.platforms.linux;
   };
 })
```
