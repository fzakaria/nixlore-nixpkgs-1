From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] doc: added docs for buildDenoPackage
Date: Thu, 15 May 2025 19:12:10 +0000
Message-ID: <407434.patch.486c50343010@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/486c50343010717c6bb968955ad085c6b849102f
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../javascript.section.md                     | 245 ++++++++++++++++++
 doc/redirects.json                            |  36 +++
 2 files changed, 281 insertions(+)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index e327eb43ea40..cbefcafb426a 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -879,6 +879,251 @@ stdenv.mkDerivation (finalAttrs: {
 })
 ```
 
+### buildDenoPackage {#javascript-buildDenoPackage}
+
+`buildDenoPackage` allows you to package Deno-based projects in Nixpkgs without the use of an auto-generated dependencies file (as used in [node2nix](#javascript-node2nix)).
+It works by utilizing Deno's cache functionality -- creating a reproducible cache that contains the dependencies of a project, and pointing Deno to it.
+
+#### buildDenoDeps {#javascript-buildDenoPackage-buildDenoDeps}
+
+For every `buildDenoPackage`, first, a [fixed output derivation](https://nix.dev/manual/nix/2.18/language/advanced-attributes.html?highlight=fixed%20output#adv-attr-outputHash) is
+created with all the dependencies mentioned in the `deno.lock`.
+This works as follows:
+1. They are installed using `deno install`.
+2. All non-reproducible data is pruned.
+3. The directories `.deno`, `node_modules` and `vendor` are copied to `$out`.
+4. The output of the FOD is checked against the `denoDepsHash`.
+5. The output is copied into the build of `buildDenoPackage`, which is not an FOD.
+6. The dependencies are installed again using `deno install`, this time from the local cache only.
+
+The `buildDenoDeps` derivation is in `passthru`, so it can be accessed from a `buildDenoPackage` derivation with `.denoDeps`
+
+Related options:
+* `denoDepsHash`: The output hash of the `buildDenoDeps` fixed output derivation.
+* `denoInstallFlags`: Flags passed to `deno install`.
+Defaults to `[ "--allow-scripts" "--frozen" ]` for `buildDenoDeps`
+and `[ "--allow-scripts" "--frozen" "--cached-only" ]` for `buildDenoPackage`
+
+#### Private registries {#javascript-buildDenoPackage-private-registries}
+There are currently 2 options, which enable the use of private registries in a `buildDenoPackage` derivation.
+
+**`denoDepsImpureEnvVars`**:
+
+A list of strings, which are names of impure environment variables passed to the `buildDenoDeps` derivation.
+They are forwarded to `deno install`.
+
+It can be used to set tokens for private NPM registries (in a `.npmrc` file).
+
+Example: `[ "NPM_TOKEN" ]`
+
+In a single-user installation of Nix, you can put the variables into the environment, when running the nix build.
+
+In multi-user installations of Nix, it's necessary to set the environment variables in the nix-daemon, probably with systemd.
+
+:::{.example}
+
+##### configure nix-daemon {#javascript-buildDenoPackage-private-registries-daemon-example}
+In NixOS' `configuration.nix`:
+
+```nix
+{
+   systemd.services.nix-daemon.environment.NPM_TOKEN = "<token>";
+}
+```
+
+In other Linux distributions use
+
+```
+$ sudo systemctl edit nix-daemon
+$ sudo systemctl cat nix-daemon
+$ sudo systemctl restart nix-daemon
+```
+
+:::
+
+**`denoDepsInjectedEnvVars`**:
+
+An attribute set with environment variables as key value pairs. Example: `{ "NPM_TOKEN" = "<token>"; }`
+
+They are forwarded to `deno install`.
+It can be used to set tokens for private NPM registries (in a `.npmrc` file).
+You could pass these tokens from the Nix CLI with `--arg`,
+however this can hurt the reproducibility of your builds and such an injected
+token will also need to be injected in every build that depends on this build.
+
+:::{.example}
+
+##### example `.npmrc` {#javascript-buildDenoPackage-private-registries-npmrc-example}
+
+```ini
+@<scope>:registry=https://<domain>/<path to private registry>
+//<domain>/<path to private registry>:_authToken=${NPM_TOKEN}
+```
+
+:::
+
+::: {.note}
+Neither approach is ideal. For `buildNpmPackage`, there exists a third
+option called `sourceOverrides`, which allows the user to inject Nix packages into
+the output `node_modules` folder.
+Since a Nix build implicitly uses the SSH keys of the machine,
+this offers a third option to access private packages.
+But this creates the requirement, that the imported package is packaged with nix first,
+and that the source code can be retrieved with SSH.
+This is possible for Deno, too, albeit it not
+completely analogous to `buildNpmPackage`'s solution.
+However, it has not been implemented yet.
+:::
+
+#### Compile to binary {#javascript-buildDenoPackage-compile-to-binary}
+
+It's possible to compile a Deno project to a single binary using `deno compile`.
+The binary will be named like the `.name` property in `deno.json`, if available,
+or the `name` attribute of the derivation.
+
+Related options:
+
+* `hostPlatform`: The [host platform](#ssec-cross-platform-parameters) the binary is built for. Defaults to `builtins.currentSystem`.
+Supported are `"x86_64-darwin", "aarch64-darwin", "x86_64-linux", "aarch64-linux"`.
+* `denoCompileFlags`: Flags passed to `deno compile`.
+* `binaryEntrypointPath`: If not `null`, create a binary using the specified path as the entrypoint,
+copy it to `$out/bin` in `installPhase`. It's prefixed by `denoWorkspacePath`, if using workspaces.
+* `denortPackage`: The package used as the Deno runtime, which is bundled with the JavaScript code to create the binary.
+Defaults to `pkgs.denort`. Don't use `pkgs.deno` for this, since that is the full Deno CLI, with all the development tooling.
+If you're cross compiling, this needs to be the `denort` of the `hostPlatform`.
+
+::: {.note}
+The binary will be dynamically linked and not executable on NixOS without [nix-ld](https://github.com/nix-community/nix-ld)
+or [other methods](https://unix.stackexchange.com/questions/522822/different-methods-to-run-a-non-nixos-executable-on-nixos).
+
+```nix
+{
+  programs.nix-ld.enable = true;
+  programs.nix-ld.libraries = with pkgs; [
+      glibc
+      gcc-unwrapped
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
+{ buildDenoPackage, pkgs }:
+buildDenoPackage {
+  pname = "myPackage";
+  version = "0.1.0";
+  denoDepsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA";
+  src = pkgs.nix-gitignore.gitignoreSource [ ] ./.;
+  binaryEntrypointPath = "main.ts";
+};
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
+* `denoTaskScript`: The task in `deno.json` that's executed with `deno task`. Defaults to `"build"`.
+* `denoTaskFlags`: Flags passed to `deno task`.
+* `denoTaskPrefix` & `denoTaskSuffix`: Unquoted strings surrounding `deno task`. For example to pipe stdout to a file.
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
+{ buildDenoPackage, pkgs }:
+buildDenoPackage {
+  pname = "myPackage";
+  version = "0.1.0";
+  denoDepsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA";
+  src = pkgs.nix-gitignore.gitignoreSource [ ] ./.;
+  denoTaskSuffix = ">out.txt";
+  installPhase = ''
+    cp ./out.txt $out
+  '';
+};
+```
+
+:::
+
+#### Workspaces {#javascript-buildDenoPackage-workspaces}
+
+Deno's workspaces are supported.
+
+To make them work, the whole project needs to added as source, since the `deno.lock`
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
+  * `denoWorkspacePath`: Path to a workspace.
+
+:::{.example}
+
+##### example workspaces {#javascript-buildDenoPackage-workspaces-example}
+
+```nix
+{ buildDenoPackage, pkgs }:
+rec {
+  sub1 = buildDenoPackage {
+    pname = "sub1";
+    version = "0.1.0";
+    denoDepsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    src = pkgs.nix-gitignore.gitignoreSource [ ] ./.;
+    denoWorkspacePath = "./sub1";
+    denoTaskFlags = ["--text" "sub1"];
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
+  * `denoDir`: Set `DENO_DIR` to this value and use it for all `deno` commands
+  * `denoFlags`: Flags passed to all `deno` commands.
+  * `denoPackage`: The Deno CLI used for all `deno` commands inside the build.
+
 ## Outside Nixpkgs {#javascript-outside-nixpkgs}
 
 There are some other tools available, which are written in the Nix language.
diff --git a/doc/redirects.json b/doc/redirects.json
index 33bb47fbc5e5..56d7653904a2 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3378,6 +3378,42 @@
   "javascript-nix-npm-buildpackage-pitfalls": [
     "index.html#javascript-nix-npm-buildpackage-pitfalls"
   ],
+  "javascript-buildDenoPackage-workspaces-example": [
+    "index.html#javascript-buildDenoPackage-workspaces-example"
+  ],
+  "javascript-buildDenoPackage-private-registries": [
+    "index.html#javascript-buildDenoPackage-private-registries"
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
+  "javascript-buildDenoPackage-private-registries-daemon-example": [
+    "index.html#javascript-buildDenoPackage-private-registries-daemon-example"
+  ],
+  "javascript-buildDenoPackage-private-registries-npmrc-example": [
+    "index.html#javascript-buildDenoPackage-private-registries-npmrc-example"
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
