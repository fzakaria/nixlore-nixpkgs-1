From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] doc: added docs for buildDenoPackage
Date: Mon, 23 Jun 2025 13:09:08 +0000
Message-ID: <419255.patch.bd54b5e47f0a@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255/commits/bd54b5e47f0a7858336b38fa30aaea7541841eb5
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../javascript.section.md                     | 321 ++++++++++++++++++
 doc/redirects.json                            |  27 ++
 doc/release-notes/rl-2511.section.md          |   1 +
 3 files changed, 349 insertions(+)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 9dd2af41957e..8f2239dbd8fc 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -915,6 +915,327 @@ stdenv.mkDerivation (finalAttrs: {
 })
 ```
 
+### buildDenoPackage {#javascript-buildDenoPackage}
+
+`buildDenoPackage` allows you to package [Deno](https://deno.com/) projects in Nixpkgs without the use of an auto-generated dependencies file (as used in [node2nix](#javascript-node2nix)).
+It works by utilizing Deno's cache functionality -- creating a reproducible cache that contains the dependencies of a project, and pointing Deno to it.
+
+::: {.important}
+
+There are a number of features that are supported by the Deno CLI, but not by this build helper.
+If a package uses one of those features, this build helper can't be used.
+
+- [`nodeModulesDir`](https://docs.deno.com/runtime/fundamentals/node/#node_modules) &
+[`--allow-scripts`](https://docs.deno.com/runtime/reference/CLI/add/#options-allow-scripts)
+- [private HTTPS repositories](https://docs.deno.com/runtime/fundamentals/modules/#private-repositories)
+- [`.npmrc`](https://docs.npmjs.com/CLI/v8/configuring-npm/npmrc)
+
+:::
+
+#### buildDenoDeps {#javascript-buildDenoPackage-buildDenoDeps}
+
+For every `buildDenoPackage`, first, a [fixed output derivation](https://nix.dev/manual/nix/2.18/language/advanced-attributes.html#adv-attr-outputHash) is
+created with all the dependencies mentioned in the `deno.lock`.
+This works as follows:
+1. The `deno.lock` is parsed and transformed. (available as a passthru at `<packageBuild>.denoDeps.transformedDenoLock`)
+1. The dependencies are fetched using JavaScript. (available as a passthru at `<packageBuild>.denoDeps.fetched`)
+1. Inside the `buildDenoPackage` derivation
+  1. The fetched files are translated into a format that Deno understands.
+  1. The dependencies are installed again using `deno install`, from the local cache only.
+
+Deno differentiates between 3 kinds of dependencies:
+
+- `npm:` from <https://npmjs.com>
+- `jsr:` from <https://jsr.io>
+- `https:` from JavaScript CDNs like:
+  - `deno.land/x`
+  - `esm.sh`
+  - `unpkg.com`
+
+Related options:
+
+*`denoDepsHash`* (String)
+
+: The output hash of the `buildDenoDeps` fixed output derivation.
+
+*`denoInstallFlags`* (Array of strings; optional)
+
+: The Flags passed to `deno install`.
+
+: _Default:_ `[ "--allow-scripts" "--frozen" "--cached-only" ]`
+
+::: {.tip}
+If you receive errors like these:
+
+```
+error: The lockfile is out of date. Run `deno install --frozen=false`, or rerun with `--frozen=false` to update it.
+```
+
+or
+
+```
+error: Import '<url>' failed.
+    0: error sending request for url (<url>): client error (Connect): dns error: failed to lookup address information: Temporary failure in name resolution: failed to lookup address information:Temporary failure in name resolution
+    1: client error (Connect)
+    2: dns error: failed to lookup address information: Temporary failure in name resolution
+    3: failed to lookup address information: Temporary failure in name resolution
+    at file:///build/source/src/lib/helpers/verifyRequest.ts:2:21
+build for <your-package> failed in buildPhase with exit code 1
+```
+
+or
+
+```
+error: Specifier not found in cache: "<url>", --cached-only is specified.
+
+ERROR: deno failed to install dependencies
+```
+
+This can happen due to the `deno install` command deducing different packages than what the actual package needs.
+
+To fix this, add the entrypoint to the install flags:
+
+```nix
+{ buildDenoPackage, nix-gitignore }:
+buildDenoPackage {
+  pname = "myPackage";
+  version = "0.1.0";
+  denoDepsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA";
+  src = nix-gitignore.gitignoreSource [ ] ./.;
+  binaryEntrypointPath = "main.ts";
+  denoInstallFlags = [
+    "--allow-scripts"
+    "--frozen"
+    "--cached-only"
+    "--entrypoint"
+    "<path/to/entrypoint/script>"
+  ];
+}
+```
+
+:::
+
+#### Compile to binary {#javascript-buildDenoPackage-compile-to-binary}
+
+It's possible to compile a Deno project to a single binary using `deno compile`.
+The binary will be named like the `.name` property in `deno.json`, if available,
+or the `name` attribute of the derivation.
+
+:::{.caution}
+It is possible that the Deno upstream introduces changes to the `deno compile` command, which inject
+non-reproducible information like timestamps into the binary, which breaks reproducibility.
+See [this issue](https://github.com/denoland/deno/issues/29619) for more information.
+:::
+
+Related options:
+
+*`hostPlatform`* (String; optional)
+
+: The [host platform](#ssec-cross-platform-parameters) the binary is built for.
+
+: _Default:_ `builtins.currentSystem`.
+
+: _Supported values:_
+  - `"x86_64-darwin"`
+  - `"aarch64-darwin"`
+  - `"x86_64-linux"`
+  - `"aarch64-linux"`
+
+*`denoCompileFlags`* (Array of string; optional)
+
+: Flags passed to `deno compile [denoTaskFlags] ${binaryEntrypointPath} [extraCompileFlags]`.
+
+*`extraCompileFlags`* (Array of string; optional)
+
+: Flags passed to `deno compile [denoTaskFlags] ${binaryEntrypointPath} [extraCompileFlags]`.
+
+*`binaryEntrypointPath`* (String or null; optional)
+
+: If not `null`, a binary is created using the specified path as the entry point.
+The binary is copied to `$out/bin` in the `installPhase`.
+
+: _Default:_ `null`
+
+: It's prefixed by `denoWorkspacePath`.
+
+*`denortPackage`* (Derivation; optional)
+
+: The package used as the Deno runtime, which is bundled with the JavaScript code to create the binary.
+
+: _Default:_ `pkgs.deno`
+
+: If you're cross compiling, this needs to be the `denort` of the `hostPlatform`.
+
+::: {.note}
+The binary will be dynamically linked and not executable on NixOS without [nix-ld](https://github.com/nix-community/nix-ld)
+or [other methods](https://unix.stackexchange.com/questions/522822/different-methods-to-run-a-non-nixos-executable-on-nixos).
+
+```nix
+# configuration.nix
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+{
+  programs.nix-ld.enable = true;
+  programs.nix-ld.libraries = with pkgs; [
+    glibc
+    gcc-unwrapped
+  ];
+}
+```
+
+:::
+
+:::{.example}
+
+##### example binary build {#javascript-buildDenoPackage-compile-to-binary-example}
+
+```nix
+{ buildDenoPackage, nix-gitignore }:
+buildDenoPackage {
+  pname = "myPackage";
+  version = "0.1.0";
+  denoDepsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA";
+  src = nix-gitignore.gitignoreSource [ ] ./.;
+  binaryEntrypointPath = "main.ts";
+}
+```
+
+:::
+
+#### Create artifacts in the build {#javascript-buildDenoPackage-artifacts-in-build}
+
+Instead of compiling to a binary, `deno task` can be executed inside the build
+to produce some artifact, which can then be copied out in the `installPhase`.
+
+Related options:
+
+*`denoTaskScript`* (String; optional)
+
+: The task in `deno.json` that's executed with `deno task`.
+
+: _Default:_ `"build"`
+
+*`denoTaskFlags`* (Array of strings; optional)
+
+: The flags passed to `deno task [denoTaskFlags] ${denoTaskScript} [extraTaskFlags]`.
+
+*`extraTaskFlags`* (Array of strings; optional)
+
+: The flags passed to `deno task [denoTaskFlags] ${denoTaskScript} [extraTaskFlags]`.
+
+*`denoTaskPrefix`* (String; optional)
+
+: An unquoted string injected before `deno task`.
+
+*`denoTaskSuffix`* (String; optional)
+
+: An unquoted string injected after `deno task` and all its flags. For example to pipe stdout to a file.
+
+:::{.example}
+
+##### example artifact build {#javascript-buildDenoPackage-artifacts-in-build-example}
+
+`deno.json`
+
+```json
+{
+    "tasks": {
+        "build": "deno run --allow-all main.ts"
+    }
+}
+```
+
+```nix
+{ buildDenoPackage, nix-gitignore }:
+buildDenoPackage {
+  pname = "myPackage";
+  version = "0.1.0";
+  denoDepsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA";
+  src = nix-gitignore.gitignoreSource [ ] ./.;
+  denoTaskSuffix = ">out.txt";
+  installPhase = ''
+    cp ./out.txt $out
+  '';
+}
+```
+
+:::
+
+#### Workspaces {#javascript-buildDenoPackage-workspaces}
+
+Deno's workspaces are supported.
+
+To make them work, the whole project needs to be added as source, since the `deno.lock`
+is always in the root of the project and contains all dependencies.
+
+This means a build with only the required dependencies of a workspace is not possible.
+Also, the `denoDepsHash` for all workspaces is the same, since they
+all share the same dependencies.
+
+When [running a task inside the build](#javascript-buildDenoPackage-artifacts-in-build),
+`denoWorkspacePath` can be used to let the task run inside a workspace.
+
+When [compiling to a binary](#javascript-buildDenoPackage-compile-to-binary),
+`binaryEntrypointPath` is prefixed by `denoWorkspacePath`.
+
+Related options:
+
+*`denoWorkspacePath`* (String; optional)
+
+: The path to a workspace.
+
+:::{.example}
+
+##### example workspaces {#javascript-buildDenoPackage-workspaces-example}
+
+```nix
+{ buildDenoPackage, nix-gitignore }:
+rec {
+  sub1 = buildDenoPackage {
+    pname = "sub1";
+    version = "0.1.0";
+    denoDepsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    src = nix-gitignore.gitignoreSource [ ] ./.;
+    denoWorkspacePath = "./sub1";
+    denoTaskFlags = [
+      "--text"
+      "sub1"
+    ];
+    denoTaskSuffix = ">out.txt";
+    installPhase = ''
+      cp out.txt $out
+    '';
+  };
+  sub2 = buildDenoPackage {
+    # Note that we are reusing denoDeps and src,
+    # since they must be the same for both workspaces.
+    inherit (sub1) denoDeps src;
+    pname = "sub2";
+    version = "0.1.0";
+    denoWorkspacePath = "./sub2";
+    binaryEntrypointPath = "./main.ts";
+  };
+}
+```
+
+:::
+
+#### Other Options {#javascript-buildDenoPackage-other-options}
+
+*`denoFlags`* (Array of string; optional)
+
+: The flags passed to all `deno` commands.
+
+*`denoPackage`* (Derivation; optional)
+
+: The Deno CLI used for all `deno` commands inside the build.
+
+: _Default:_ `pkgs.deno`
+
 ## Outside Nixpkgs {#javascript-outside-nixpkgs}
 
 There are some other tools available, which are written in the Nix language.
diff --git a/doc/redirects.json b/doc/redirects.json
index 8f7810698bbc..6141ed15ae2c 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3444,6 +3444,33 @@
   "javascript-nix-npm-buildpackage-pitfalls": [
     "index.html#javascript-nix-npm-buildpackage-pitfalls"
   ],
+  "javascript-buildDenoPackage-workspaces-example": [
+    "index.html#javascript-buildDenoPackage-workspaces-example"
+  ],
+  "javascript-buildDenoPackage-buildDenoDeps": [
+    "index.html#javascript-buildDenoPackage-buildDenoDeps"
+  ],
+  "javascript-buildDenoPackage-artifacts-in-build": [
+    "index.html#javascript-buildDenoPackage-artifacts-in-build"
+  ],
+  "javascript-buildDenoPackage-artifacts-in-build-example": [
+    "index.html#javascript-buildDenoPackage-artifacts-in-build-example"
+  ],
+  "javascript-buildDenoPackage-compile-to-binary-example": [
+    "index.html#javascript-buildDenoPackage-compile-to-binary-example"
+  ],
+  "javascript-buildDenoPackage-workspaces": [
+    "index.html#javascript-buildDenoPackage-workspaces"
+  ],
+  "javascript-buildDenoPackage": [
+    "index.html#javascript-buildDenoPackage"
+  ],
+  "javascript-buildDenoPackage-other-options": [
+    "index.html#javascript-buildDenoPackage-other-options"
+  ],
+  "javascript-buildDenoPackage-compile-to-binary": [
+    "index.html#javascript-buildDenoPackage-compile-to-binary"
+  ],
   "language-julia": [
     "index.html#language-julia"
   ],
diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index be0217132c9d..61302554311d 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -77,6 +77,7 @@
   * `$debug/lib/debug/.build-id/48/3bd7f7229bdb06462222e1e353e4f37e15c293.sourceoverlay` is a symlink to a directory with the same structure as the expanded `$sourceRoot` but containing only a copy of files which were patched during the build
   * `$debug/lib/debug/.build-id/48/3bd7f7229bdb06462222e1e353e4f37e15c293.debug` is the file containing debug symbols (like before).
 
+- `buildDenoPackage` was added [see docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#avascript-buildDenoPackage) for more details
 
 ## Nixpkgs Library {#sec-nixpkgs-release-25.11-lib}
 
