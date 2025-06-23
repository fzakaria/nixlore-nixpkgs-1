From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] buildDenoPackage: add support for special type imports that can be missing from the lockfile
Date: Mon, 23 Jun 2025 13:09:09 +0000
Message-ID: <419255.patch.1cf477cbd3f5@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255/commits/1cf477cbd3f5a2846ef75a2737a1e494234eca06
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../javascript.section.md                     |  5 ++
 .../deno/build-deno-package/default.nix       | 45 ++++++----
 .../hooks/deno-config-hook.sh                 | 20 +++++
 .../deno/fetch-deno-deps/default.nix          |  8 +-
 .../deno/fetch-deno-deps/readme.md            | 63 ++++++++++++++
 .../lockfile-transformer.ts                   | 55 ++++++++++--
 .../scripts/deno/src/types.d.ts               |  2 +
 .../deno/ts-types-preprocessor/default.nix    | 46 ++++++++++
 .../ts-types-preprocessor/tests/expected.json |  7 ++
 .../tests/with-reference-types.ts             |  8 ++
 .../tests/with-ts-types.ts                    |  8 ++
 .../build-deno-package/binaries/default.nix   |  6 +-
 .../binaries/with-https-and-npm/deno.json     | 11 ++-
 .../binaries/with-https-and-npm/deno.lock     | 84 +++++++++++++++++++
 .../binaries/with-https-and-npm/main.ts       | 14 +++-
 .../binaries/with-https-and-npm/types.d.ts    |  1 +
 .../build-deno-package/external/default.nix   |  6 +-
 .../build-deno-package/workspaces/default.nix |  2 +-
 18 files changed, 358 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/build-support/deno/ts-types-preprocessor/default.nix
 create mode 100644 pkgs/build-support/deno/ts-types-preprocessor/tests/expected.json
 create mode 100644 pkgs/build-support/deno/ts-types-preprocessor/tests/with-reference-types.ts
 create mode 100644 pkgs/build-support/deno/ts-types-preprocessor/tests/with-ts-types.ts
 create mode 100644 pkgs/test/build-deno-package/binaries/with-https-and-npm/types.d.ts

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 8f2239dbd8fc..eb58fbe95b65 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -929,6 +929,11 @@ If a package uses one of those features, this build helper can't be used.
 [`--allow-scripts`](https://docs.deno.com/runtime/reference/CLI/add/#options-allow-scripts)
 - [private HTTPS repositories](https://docs.deno.com/runtime/fundamentals/modules/#private-repositories)
 - [`.npmrc`](https://docs.npmjs.com/CLI/v8/configuring-npm/npmrc)
+- [`@ts-types`](https://docs.deno.com/runtime/reference/ts_config_migration/#providing-types-when-importing) &
+[triple slash directive with types](https://docs.deno.com/runtime/reference/ts_config_migration/#triple-slash-directive) &
+[`deno.json`'s `compilerOption.types`](https://docs.deno.com/runtime/reference/ts_config_migration/#supplying-%22types%22-in-deno.json),
+only if they import a package with `jsr:` or `npm:` but don't specify an explicit version (this would break reproducibility).
+In those cases you can still pass `denoCompileFlags = ["--no-check"]` to disable type checking.
 
 :::
 
diff --git a/pkgs/build-support/deno/build-deno-package/default.nix b/pkgs/build-support/deno/build-deno-package/default.nix
index 10b4140120b1..5c4707b90c61 100644
--- a/pkgs/build-support/deno/build-deno-package/default.nix
+++ b/pkgs/build-support/deno/build-deno-package/default.nix
@@ -10,12 +10,6 @@
   lib,
   callPackage,
 }:
-let
-  vendorJsonName = "vendor.json";
-  npmJsonName = "npm.json";
-  denoDir = ".deno";
-  vendorDir = "vendor";
-in
 {
   name ? "${args.pname}-${args.version}",
   src ? null,
@@ -25,15 +19,7 @@ in
   hostPlatform ? stdenvNoCC.hostPlatform.system,
   # TODO: impure env vars passthru for npm tokens and deno auth tokens
   # TODO: source overrides like in buildNpmPackage
-  denoDeps ? fetchDenoDeps {
-    inherit
-      vendorJsonName
-      npmJsonName
-      ;
-    denoLock = src + "/deno.lock";
-    name = "${name}-deno-deps";
-    hash = denoDepsHash;
-  },
+  denoDeps ? null,
   # The package used for every deno command in the build
   denoPackage ? deno,
   # The package used as the runtime that is bundled with the the src to create the binary.
@@ -108,11 +94,34 @@ let
     "arm64-linux" = "aarch64-unknown-linux-gnu";
     "aarch64-linux" = "aarch64-unknown-linux-gnu";
   };
+
   hostPlatform_ =
     if builtins.hasAttr hostPlatform systemLookupTable then
       systemLookupTable."${hostPlatform}"
     else
       (lib.systems.elaborate hostPlatform).config;
+
+  tsTypesJson = (callPackage ../ts-types-preprocessor/default.nix { }).ts-types-json { inherit src; };
+
+  denoDeps' =
+    if denoDeps != null then
+      denoDeps
+    else
+      fetchDenoDeps {
+        inherit
+          vendorJsonName
+          npmJsonName
+          tsTypesJson
+          ;
+        denoLock = src + "/deno.lock";
+        name = "${name}-deno-deps";
+        hash = denoDepsHash;
+      };
+
+  vendorJsonName = "vendor.json";
+  npmJsonName = "npm.json";
+  denoDir = ".deno";
+  vendorDir = "vendor";
 in
 stdenvNoCC.mkDerivation (
   args'
@@ -135,7 +144,8 @@ stdenvNoCC.mkDerivation (
       npmJsonName
       ;
 
-    denoDeps = denoDeps.fetched;
+    tsTypesJsonPath = "${tsTypesJson}";
+    denoDeps = denoDeps'.fetched;
 
     nativeBuildInputs = nativeBuildInputs ++ [
       # Prefer passed hooks
@@ -155,7 +165,8 @@ stdenvNoCC.mkDerivation (
     dontFixup = if binaryEntrypointPath != null then false else dontFixup;
 
     passthru = {
-      inherit denoDeps;
+      denoDeps = denoDeps';
+      tsTypesJson = tsTypesJson;
     };
 
     meta = (args.meta or { }) // {
diff --git a/pkgs/build-support/deno/build-deno-package/hooks/deno-config-hook.sh b/pkgs/build-support/deno/build-deno-package/hooks/deno-config-hook.sh
index ee24b602c734..78a85b92366e 100644
--- a/pkgs/build-support/deno/build-deno-package/hooks/deno-config-hook.sh
+++ b/pkgs/build-support/deno/build-deno-package/hooks/deno-config-hook.sh
@@ -50,6 +50,26 @@ denoConfigHook() {
     exit 1
   fi
 
+  local -r cacheTsTypes="$denoDeps/ts-types.json"
+  local -r srcTsTypes="$tsTypesJsonPath"
+
+  echo "Validating consistency between $srcTsTypes and $cacheTsTypes"
+  if ! diff "$srcTsTypes" "$cacheTsTypes"; then
+    echo
+    echo "ERROR: denoDepsHash is out of date"
+    echo
+    echo "The @ts-types in src are not the same as the in $denoDeps."
+    echo
+    echo "To fix the issue:"
+    echo '1. Use `lib.fakeHash` as the denoDepsHash value'
+    echo "2. Build the derivation and wait for it to fail with a hash mismatch"
+    echo "3. Copy the 'got: sha256-' value back into the denoDepsHash field"
+    echo
+
+    exit 1
+  fi
+
+
   # NOTE: we need to use vendor in the build too, since we used it for the deps
   useVendor() {
     jq '.vendor = true' deno.json >temp.json &&
diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index 0402bc5bc826..5b645c3b3ae4 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -10,6 +10,7 @@ let
   transformDenoLock =
     {
       denoLock,
+      tsTypesJson,
     }:
     stdenvNoCC.mkDerivation {
       name = "transformed-deno-lock";
@@ -19,6 +20,7 @@ let
         mkdir -p $out
         lockfile-transformer \
           --in-path ${denoLock} \
+          --in-path-ts-types ${tsTypesJson} \
           --out-path-jsr $out/jsr.json \
           --out-path-npm $out/npm.json \
           --out-path-https $out/https.json;
@@ -36,6 +38,7 @@ let
       denoLock,
       hash,
       name,
+      tsTypesJson,
     }:
     stdenvNoCC.mkDerivation {
       inherit name;
@@ -50,6 +53,7 @@ let
           --out-path-vendored ${vendorJsonName} \
           --out-path-npm ${npmJsonName};
         cp ${denoLock} $out/deno.lock
+        cp ${tsTypesJson} $out/ts-types.json
       '';
       nativeBuildInputs = [
         fetch-deno-deps-scripts
@@ -71,9 +75,10 @@ in
       hash ? lib.fakeHash,
       vendorJsonName,
       npmJsonName,
+      tsTypesJson,
     }:
     let
-      transformedDenoLock = transformDenoLock { inherit denoLock; };
+      transformedDenoLock = transformDenoLock { inherit denoLock tsTypesJson; };
 
       fetched = singleFodFetcher {
         inherit
@@ -83,6 +88,7 @@ in
           vendorJsonName
           npmJsonName
           name
+          tsTypesJson
           ;
       };
     in
diff --git a/pkgs/build-support/deno/fetch-deno-deps/readme.md b/pkgs/build-support/deno/fetch-deno-deps/readme.md
index b6bb9baa666e..ef880086195b 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/readme.md
+++ b/pkgs/build-support/deno/fetch-deno-deps/readme.md
@@ -587,3 +587,66 @@ It enables the user to associate a `@scope` with a custom URL, and associate tha
 Then we need to extract the `(@scope, domain)` pairs.
 Then we need to adapt the construction of NPM URLs for the relevant scopes.
 And then provide all `curl` calls to the respective domain with the respective auth headers.
+
+### `@ts-types`, triple slash directive and `deno.json`'s `compilerOption.types`
+
+[`@ts-types`](https://docs.deno.com/runtime/reference/ts_config_migration/#providing-types-when-importing)
+formerly called `@deno-types`, is an annotation that can be made above import
+statements in js code.
+
+The
+[triple slash directive](https://docs.deno.com/runtime/reference/ts_config_migration/#triple-slash-directive)
+can be placed in `.d.ts` files and can also import types.
+
+
+[`deno.json`'s `compilerOption.types`](https://docs.deno.com/runtime/reference/ts_config_migration/#supplying-%22types%22-in-deno.json)
+is a list of `packageSpecifier`s that can be placed
+files to import types as well.
+
+These imported files can be any `packageSpecifier`, so absolute or relative
+paths, as well as `https://`, `jsr:` and `npm:` specifiers.
+
+(although I did no testing with `jsr:` packages, since there were no extra types on jsr as packages)
+
+Deno will download these files lazily, only when type checking was triggered
+with e.g. `deno check` or `deno compile`.
+
+If developers don't do that locally, the files won't be added to the lock-file,
+but type checking during build will still fail, as Deno will try to download the
+missing types file.
+
+`https://` specifiers don't get added to the lock-file, even if they are
+downloaded while developing.
+
+This leaves us with the problem that sometimes such a specifier is not part of the
+lock-file, but the fetcher already needs to know about them.
+
+We could pass the entire source files along with the lock file to the fetcher,
+but this creates problems with the updating of the hash.
+
+There is a check in the `buildDenoPackage` that tells the user that the lock
+file has changed and they need to update the `denoDepsHash`, which will then
+result in a refetch.
+
+Doing the same thing for the whole source code would mean refetching on every
+code change while developing.
+
+Instead, what we need is another derivation, before the fetching step, that
+takes the source files as input and returns a JSON containing all the
+_hidden_ `packageSpecifiers` in the source code.
+This JSON is passed to the `lockfile-transformer` and the
+`packageSpecifiers` in it are merged with the specifiers from the lock-file.
+The JSON is also passed to the fetcher and the fetcher copies it to `$out`.
+The JSON in the fetcher derivation can then be checked every time when
+building and, if it changes, the user needs to update the `denoDepsHash`.
+
+**NOT IMPLEMENTED**: These all these `packageSpecifier`s can be written without a version.
+This does not matter for `https:` case, since those are fetched as is,
+but for the `jsr:` and `npm:` case, we need to construct a URL from the package specifier
+and to do that we need a version.
+NPM and JSR offer discovery mechanisms to discover the latest version from their API,
+but we can't do that, since the latest version is mutable.
+We would have to do this in the fetcher-step and depending on the latest version of a types file,
+the whole hash of the fetcher derivation could change, which would break reproducibility
+and cause unnecessary rebuilds.
+So this build helper requires there to be a version for the `jsr:` and `npm:` cases.
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
index 7e172e55f1b9..20345f8a84f3 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/lockfile-transformer/lockfile-transformer.ts
@@ -4,6 +4,7 @@ type Config = LockfileTransformerConfig;
 function getConfig(): Config {
   const flagsParsed = {
     "in-path": "",
+    "in-path-ts-types": "",
     "out-path-jsr": "",
     "out-path-npm": "",
     "out-path-https": "",
@@ -22,19 +23,61 @@ function getConfig(): Config {
     }
   });
 
-  return {
-    lockfile: JSON.parse(
-      new TextDecoder("utf-8").decode(
-        Deno.readFileSync(flagsParsed["in-path"]),
-      ),
+  const tsTypesJson: TsTypesJson = JSON.parse(
+    new TextDecoder().decode(
+      Deno.readFileSync(flagsParsed["in-path-ts-types"]),
+    ),
+  );
+
+  const lockfile = JSON.parse(
+    new TextDecoder("utf-8").decode(
+      Deno.readFileSync(flagsParsed["in-path"]),
     ),
+  );
+  const tsTypes = transformTsTypes(tsTypesJson);
+
+  lockfile.jsr = { ...tsTypes.jsr, ...lockfile.jsr };
+  lockfile.remote = { ...tsTypes.remote, ...lockfile.remote };
+  lockfile.npm = { ...tsTypes.npm, ...lockfile.npm };
+
+  return {
+    lockfile,
     outPathJsr: flagsParsed["out-path-jsr"],
     outPathNpm: flagsParsed["out-path-npm"],
     outPathHttps: flagsParsed["out-path-https"],
+    inPathTsTypes: flagsParsed["in-path-ts-types"],
     inPath: flagsParsed["in-path"],
   };
 }
 
+function transformTsTypes(
+  tsTypes: TsTypesJson,
+): Pick<DenoLock, "jsr" | "npm" | "remote"> {
+  const result: Pick<DenoLock, "jsr" | "npm" | "remote"> = {
+    jsr: {},
+    npm: {},
+    remote: {},
+  };
+  for (const packageSpecifier of tsTypes) {
+    if (packageSpecifier.match(/^https?:/)) {
+      result.remote[packageSpecifier] = "";
+    } else if (packageSpecifier.match(/^jsr:/)) {
+      result.jsr[packageSpecifier] = { integrity: "", dependencies: [] };
+    } else if (packageSpecifier.match(/^npm:/)) {
+      result.npm[packageSpecifier] = {
+        integrity: "",
+        optionalDependencies: [],
+        dependencies: [],
+      };
+    } else {
+      throw new Error(
+        `Invalid package specifier received from ts-types-preprocessor: ${packageSpecifier}`,
+      );
+    }
+  }
+  return result;
+}
+
 function parsePackageSpecifier(fullString: string): PackageSpecifier {
   const matches = fullString.match(/^((.+):)?(@(.+)\/)?(.+)$/);
   if (!matches) {
@@ -46,7 +89,7 @@ function parsePackageSpecifier(fullString: string): PackageSpecifier {
   const split = nameVersionSuffix.split("_");
   const nameVersionMatch = split[0].match(/^(.+)@(.+)$/);
   if (!nameVersionMatch) {
-    throw new Error(`Invalid name@version format in: ${split[0]}`);
+    throw new Error(`Invalid name@version format (version is required) in: "${split[0]}" in string "${fullString}"`);
   }
   const name = nameVersionMatch[1];
   const version = nameVersionMatch[2];
diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
index eb0186740768..5125d547c36e 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/types.d.ts
@@ -1,5 +1,7 @@
+type TsTypesJson = Array<string>;
 type LockfileTransformerConfig = {
   inPath: PathString;
+  inPathTsTypes: PathString;
   outPathJsr: PathString;
   outPathNpm: PathString;
   outPathHttps: PathString;
diff --git a/pkgs/build-support/deno/ts-types-preprocessor/default.nix b/pkgs/build-support/deno/ts-types-preprocessor/default.nix
new file mode 100644
index 000000000000..cf8807ec99af
--- /dev/null
+++ b/pkgs/build-support/deno/ts-types-preprocessor/default.nix
@@ -0,0 +1,46 @@
+{
+  stdenvNoCC,
+  jq,
+  runCommand,
+}:
+let
+  ts-types-json =
+    {
+      name ? "deno-ts-types-json",
+      src,
+    }:
+    let
+      tsTypesSearchTerms = [
+        "@ts-types"
+        "@deno-types"
+      ];
+      tsTypessearchString = builtins.concatStringsSep "|" tsTypesSearchTerms;
+      referenceTypesSearchString = "[[:space:]]*/// [[:space:]]*<reference [[:space:]]*types[[:space:]]*=";
+    in
+    stdenvNoCC.mkDerivation {
+      inherit name src;
+      nativeBuildInputs = [
+        jq
+      ];
+      buildPhase = ''
+        grep -r -E '${tsTypessearchString}' . | sed -n -E 's!^.*(${tsTypessearchString})[[:space:]]*=[[:space:]]*"((https?://|npm:|jsr:).*)"$!\2!p' | jq -Rn '[inputs] | unique' > ts-types.json || true;
+        grep -r -E '${referenceTypesSearchString}' . | sed -n -E 's!^.*${referenceTypesSearchString}[[:space:]]*"((https?://|npm:|jsr:).*)"[[:space:]]*/>[[:space:]]*$!\1!p' | jq -Rn '[inputs] | unique' > reference-types.json || true;
+        jq -r '.compilerOptions.types? // []' < ./deno.json > deno-json-types.json
+        jq -s 'add | unique | sort' ts-types.json reference-types.json deno-json-types.json > $out;
+      '';
+      passthru = { inherit tests; };
+    };
+  tests = {
+    withTsTypes =
+      let
+        actual = ts-types-json { src = ./tests; };
+      in
+      runCommand "withTsTypes" { } ''
+        diff ${./tests/expected.json} ${actual};
+        touch $out;
+      '';
+  };
+in
+{
+  inherit ts-types-json;
+}
diff --git a/pkgs/build-support/deno/ts-types-preprocessor/tests/expected.json b/pkgs/build-support/deno/ts-types-preprocessor/tests/expected.json
new file mode 100644
index 000000000000..48973528ba49
--- /dev/null
+++ b/pkgs/build-support/deno/ts-types-preprocessor/tests/expected.json
@@ -0,0 +1,7 @@
+[
+  "http://asdf.com/asdf",
+  "https://asdf.com/asdf",
+  "jsr:@asdf/asdf",
+  "npm:@asdf/asdf",
+  "npm:@other/asdf"
+]
diff --git a/pkgs/build-support/deno/ts-types-preprocessor/tests/with-reference-types.ts b/pkgs/build-support/deno/ts-types-preprocessor/tests/with-reference-types.ts
new file mode 100644
index 000000000000..549f9ee943a7
--- /dev/null
+++ b/pkgs/build-support/deno/ts-types-preprocessor/tests/with-reference-types.ts
@@ -0,0 +1,8 @@
+/// <reference types="http://asdf.com/asdf" />
+/// <reference types="https://asdf.com/asdf" />
+/// <reference types="jsr:@asdf/asdf" />
+some code
+
+/// <reference types="npm:@other/asdf" />
+/// <reference types="./asdf.asdf" />
+doesn't matter
diff --git a/pkgs/build-support/deno/ts-types-preprocessor/tests/with-ts-types.ts b/pkgs/build-support/deno/ts-types-preprocessor/tests/with-ts-types.ts
new file mode 100644
index 000000000000..f2e7ac8958ec
--- /dev/null
+++ b/pkgs/build-support/deno/ts-types-preprocessor/tests/with-ts-types.ts
@@ -0,0 +1,8 @@
+// @ts-types="http://asdf.com/asdf"
+// @ts-types="https://asdf.com/asdf"
+// @deno-types="jsr:@asdf/asdf"
+some code
+
+// @ts-types="npm:@asdf/asdf"
+// @ts-types="./asdf.asdf"
+doesn't matter
diff --git a/pkgs/test/build-deno-package/binaries/default.nix b/pkgs/test/build-deno-package/binaries/default.nix
index 3ecfea16774b..7df6cacf71eb 100644
--- a/pkgs/test/build-deno-package/binaries/default.nix
+++ b/pkgs/test/build-deno-package/binaries/default.nix
@@ -5,13 +5,13 @@
     version = "0.1.0";
     src = nix-gitignore.gitignoreSource [ ] ./just-jsr;
     binaryEntrypointPath = "./main.ts";
-    denoDepsHash = "sha256-KKJxjrvgmtohU4nZc6JOLlRkOAEFLZV5ZS02AtEf8n8=";
+    denoDepsHash = "sha256-409W3v0E+wlFTiCXDUc5fJUwCzrmNaUKoqfRQReah3E=";
     targetSystem = "x86_64-linux";
   };
   with-https-linux = buildDenoPackage rec {
     pname = "test-deno-build-binaries-with-https-${targetSystem}";
     version = "0.1.0";
-    denoDepsHash = "sha256-LHVhHbMRiCp5HlJIjKYiBwiRqgrTc2+37c5SimM2up8=";
+    denoDepsHash = "sha256-WtLL5X89y5xNwUniL5KBZtTvfzh3MYMywyCGH1Vw7hY=";
     src = nix-gitignore.gitignoreSource [ ] ./with-https;
     denoCompileFlags = [ "--allow-import=unpkg.com:443,jsr.io:443,deno.land:443,esm.sh:443" ];
     binaryEntrypointPath = "./main.ts";
@@ -20,7 +20,7 @@
   with-https-and-npm-linux = buildDenoPackage rec {
     pname = "test-deno-build-binaries-with-https-and-npm-${targetSystem}";
     version = "0.1.0";
-    denoDepsHash = "sha256-l3uKWyVNCGNd/yJXTInbaVIsWqfaqh6NKroKkUubcaQ=";
+    denoDepsHash = "sha256-rfSyyZBT7ZYSuRRxHhZz3OctQ21fCuUDPznXVGnw4nQ=";
     src = nix-gitignore.gitignoreSource [ ] ./with-https-and-npm;
     denoCompileFlags = [ "--allow-import=unpkg.com:443,jsr.io:443,deno.land:443,esm.sh:443" ];
     binaryEntrypointPath = "./main.ts";
diff --git a/pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.json b/pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.json
index b0abc5639a36..603fa6df291e 100644
--- a/pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.json
+++ b/pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.json
@@ -6,11 +6,20 @@
   "imports": {
       "@luca/cases": "jsr:@luca/cases@1.0.0",
       "@std/cli": "jsr:@std/cli@1.0.17",
+      "abs": "npm:abs@^1.3.15",
+      "absolute": "npm:absolute@^0.0.1",
+      "bufferstream": "npm:bufferstream@^0.6.2",
       "cases": "https://deno.land/x/case@2.2.0/mod.ts",
       "cowsay": "https://esm.sh/cowsay@1.6.0",
       "camelcase": "https://unpkg.com/camelcase@8.0.0",
       "cowsay-esm": "https://esm.sh/cowsay@1.6.0",
-      "cowsay": "npm:cowsay@1.6.0"
+      "cowsay": "npm:cowsay@1.6.0",
+      "buffers": "npm:buffers@0.1.1"
+  },
+  "compilerOptions": {
+    "types": [
+      "https://esm.sh/@types/buffers@0.1.34/index.d.ts"
+    ]
   },
   "vendor": true
 }
diff --git a/pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.lock b/pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.lock
index 0601e67a61f8..789f0a37268a 100644
--- a/pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.lock
+++ b/pkgs/test/build-deno-package/binaries/with-https-and-npm/deno.lock
@@ -3,6 +3,12 @@
   "specifiers": {
     "jsr:@luca/cases@1.0.0": "1.0.0",
     "jsr:@std/cli@1.0.17": "1.0.17",
+    "npm:@types/absolute@0.0.32": "0.0.32",
+    "npm:@types/bufferstream@0.6.40": "0.6.40",
+    "npm:abs@^1.3.15": "1.3.15",
+    "npm:absolute@^0.0.1": "0.0.1",
+    "npm:buffers@0.1.1": "0.1.1",
+    "npm:bufferstream@~0.6.2": "0.6.2",
     "npm:cowsay@1.6.0": "1.6.0"
   },
   "jsr": {
@@ -14,6 +20,30 @@
     }
   },
   "npm": {
+    "@types/absolute@0.0.32": {
+      "integrity": "sha512-jif86Xt4RqeqhpjbyEDFPjZQVFzvYg7vfu0MFqON+qwaYXeQhbiXO3Nps5LHzuuAbC7ET/eTwM8wdztDmzby7A=="
+    },
+    "@types/bufferstream@0.6.40": {
+      "integrity": "sha512-MIwQGEfVMrbcMetftWD8Jz75xk3nMUPbaDjlDKvs6FQDKEnfTTsgKliMjEt86qlSlXEb6Ba2mk8vPcbGTZOasw==",
+      "dependencies": [
+        "@types/node"
+      ]
+    },
+    "@types/node@22.15.15": {
+      "integrity": "sha512-R5muMcZob3/Jjchn5LcO8jdKwSCbzqmPB6ruBxMcf9kbxtniZHP327s6C37iOfuw8mbKK3cAQa7sEl7afLrQ8A==",
+      "dependencies": [
+        "undici-types"
+      ]
+    },
+    "abs@1.3.15": {
+      "integrity": "sha512-bpFChpVyZ2F2ppgx7qjZ5TTEO6VVwBauUZDZibpclRGhfcXTHyj11nlqwrg5dN1knxCchssROehm76uCcCayRA==",
+      "dependencies": [
+        "ul"
+      ]
+    },
+    "absolute@0.0.1": {
+      "integrity": "sha512-Zs3Sz3lmEIH76fvnc4jto4CpuI5bhU2TD+jtBYVIfXnjFm+49y1opKxNy4gtNF+xSLBL7hXRpLwypc+o2MzBIQ=="
+    },
     "ansi-regex@3.0.1": {
       "integrity": "sha512-+O9Jct8wf++lXxxFc4hc8LsjaSq0HFzzL7cVsw8pRDIPdjKD2mT4ytDZlLuSBZ4cLKZFXIrMGO7DbQCtMJJMKw=="
     },
@@ -26,6 +56,25 @@
         "color-convert"
       ]
     },
+    "bufferjs@3.0.1": {
+      "integrity": "sha512-qrCIGPcd9ODawCNyqR2o55zgaC/r7XHZ7oUh2s99uk+NVBS3SjIHigxS1S2KXpt8wsoQxAN55iPi8GIH8TGMRg=="
+    },
+    "buffers@0.1.1": {
+      "integrity": "sha512-9q/rDEGSb/Qsvv2qvzIzdluL5k7AaJOTrw23z9reQthrbF7is4CtlT0DXyO1oei2DCp4uojjzQ7igaSHp1kAEQ=="
+    },
+    "bufferstream@0.6.2": {
+      "integrity": "sha512-isI8n1h1VGBzaLF2frXS50RIWaCSBEVo/U5C3SZFJgbl3AL1CVWHHrRpFt93VTViT6X5nJ9KjRY0neF+afhggg==",
+      "dependencies": [
+        "bufferjs"
+      ],
+      "optionalDependencies": [
+        "buffertools"
+      ]
+    },
+    "buffertools@2.1.6": {
+      "integrity": "sha512-qPLf2TQir/ITCZXLG6nj8J2A2ntAefeReXzFzF9hyDLd7+nHFI6fnd7dRuQF+hY3etA7mSezRkUuWXMH1eMJOg==",
+      "scripts": true
+    },
     "camelcase@5.3.1": {
       "integrity": "sha512-L28STB170nwWS63UjtlEOE3dldQApaJXZkOI1uMFfzf3rRuPegHaHesyee+YxQ+W6SvRDQV6UrdOdRiR153wJg=="
     },
@@ -59,6 +108,12 @@
     "decamelize@1.2.0": {
       "integrity": "sha512-z2S+W9X73hAUUki+N+9Za2lBlun89zigOyGrsax+KUQ6wKW4ZoWpEYBkGhQjwAjjDCkWxhY0VKEhk8wzY7F5cA=="
     },
+    "deffy@2.2.5": {
+      "integrity": "sha512-6TX2cfIo97eKqWmqgMDAUulCwnveAe3K+4VGsTGPJsL3NtSEnSBFZ3sUXdS4EBhZ8GbdaZBzXQ04ton18dJrug==",
+      "dependencies": [
+        "typpy"
+      ]
+    },
     "emoji-regex@8.0.0": {
       "integrity": "sha512-MSjYzcWNOA0ewAHpz0MxpYFvwg6yjy1NG3xteoqz644VCo/RPgnr1/GGt+ic3iJTzQ8Eu3TdM14SawnVUmGE6A=="
     },
@@ -69,6 +124,12 @@
         "path-exists"
       ]
     },
+    "function.name@1.0.14": {
+      "integrity": "sha512-s99L814NRuLxwF2sJMIcLhkQhueGXb3oKyvorzrUKKwlVB0SBbWrgZt4+EwKAo3ujCXnT7vshmCvXgZA09kCMw==",
+      "dependencies": [
+        "noop6"
+      ]
+    },
     "get-caller-file@2.0.5": {
       "integrity": "sha512-DyFP3BM/3YHTQOCUL/w0OZHR0lpKeGrxotcHWcqNEdnltqFwXVfhEBQ94eIo34AfQpo0rGki4cyIiftY06h2Fg=="
     },
@@ -87,6 +148,9 @@
         "p-locate"
       ]
     },
+    "noop6@1.0.10": {
+      "integrity": "sha512-WZvuCILZFZHK+WuqCQwxLBGllkBK1ct8s8Mu9FMDbEsBE6/bqNxyFGbX7Xky+6bYFL8X2Ou4Cis4CJyrwXLvQA=="
+    },
     "p-limit@2.3.0": {
       "integrity": "sha512-//88mFWSJx8lxCzwdAABTJL2MyWB12+eIY7MDL2SqLmAkeKU9qxRvWuSyTjm3FUmpBEMuFfckAIqEaVGUDxb6w==",
       "dependencies": [
@@ -144,6 +208,22 @@
     "strip-final-newline@2.0.0": {
       "integrity": "sha512-BrpvfNAE3dcvq7ll3xVumzjKjZQ5tI1sEUIKr3Uoks0XUl45St3FlatVqef9prk4jRDzhW6WZg+3bk93y6pLjA=="
     },
+    "typpy@2.4.0": {
+      "integrity": "sha512-a16Uv5doNtvHzaG4wZCHmXN+l9xxmTMpyODtPz7B3DSTsDVNXilTSJGuNw68sUh0Un4bf+ghRMbEcJCI6r06mQ==",
+      "dependencies": [
+        "function.name"
+      ]
+    },
+    "ul@5.2.16": {
+      "integrity": "sha512-v1YrSEsJZpJsywzF/MKgsQwMdOwBlwwmNiUOJh/yX6FHrq7dYjeua1YOhLV0q0KioqEFZC4P7MsKmpEsGdZz3w==",
+      "dependencies": [
+        "deffy",
+        "typpy"
+      ]
+    },
+    "undici-types@6.21.0": {
+      "integrity": "sha512-iwDZqg0QAGrg9Rav5H4n0M64c3mkR59cJ6wQp+7C4nI0gsmExaedaYLNO44eT4AtBBwjbTiGPMlt2Md0T9H9JQ=="
+    },
     "which-module@2.0.1": {
       "integrity": "sha512-iBdZ57RDvnOR9AGBhML2vFZf7h8vmBjhoaZqODJBFWHVtKkDmKuHai3cx5PgVMrX5YDNp27AofYbAwctSS+vhQ=="
     },
@@ -215,6 +295,10 @@
     "dependencies": [
       "jsr:@luca/cases@1.0.0",
       "jsr:@std/cli@1.0.17",
+      "npm:abs@^1.3.15",
+      "npm:absolute@^0.0.1",
+      "npm:buffers@0.1.1",
+      "npm:bufferstream@~0.6.2",
       "npm:cowsay@1.6.0"
     ]
   }
diff --git a/pkgs/test/build-deno-package/binaries/with-https-and-npm/main.ts b/pkgs/test/build-deno-package/binaries/with-https-and-npm/main.ts
index e972a4f81e77..a157b8a28bb6 100644
--- a/pkgs/test/build-deno-package/binaries/with-https-and-npm/main.ts
+++ b/pkgs/test/build-deno-package/binaries/with-https-and-npm/main.ts
@@ -4,6 +4,17 @@ import { say as say_esm } from "cowsay-esm";
 import { pascalCase } from "cases";
 import { parseArgs } from "@std/cli";
 import camelCase2 from "camelcase";
+// @ts-types="npm:@types/absolute@0.0.32"
+import absolute from "absolute";
+// @deno-types="https://esm.sh/@types/abs@1.3.4/index.d.ts"
+import abs from "abs";
+import BufferStream from "bufferstream"
+import { } from "./types.d.ts"
+// this type comes from `deno.json`.compilerOptions.types
+import type Buffers from "buffers"
+
+const stream = new BufferStream({encoding:'utf8', size:'none'})
+type my = Buffers;
 
 const flags = parseArgs(Deno.args, {
   string: ["text"],
@@ -13,7 +24,8 @@ if (!flags.text) {
   throw "--text required but not specified";
 }
 
-
+console.log(absolute("/text"))
+console.log(abs("./text"))
 console.log(camelCase(say({ text: flags.text })));
 console.log(camelCase2(say({ text: flags.text })));
 console.log(pascalCase(say({ text: flags.text })));
diff --git a/pkgs/test/build-deno-package/binaries/with-https-and-npm/types.d.ts b/pkgs/test/build-deno-package/binaries/with-https-and-npm/types.d.ts
new file mode 100644
index 000000000000..7a1fad42764c
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/with-https-and-npm/types.d.ts
@@ -0,0 +1 @@
+/// <reference types="npm:@types/bufferstream@0.6.40" />
diff --git a/pkgs/test/build-deno-package/external/default.nix b/pkgs/test/build-deno-package/external/default.nix
index 49a0614bc89f..1d9a0f4af2ab 100644
--- a/pkgs/test/build-deno-package/external/default.nix
+++ b/pkgs/test/build-deno-package/external/default.nix
@@ -3,7 +3,7 @@
   readma-cli-linux = buildDenoPackage rec {
     pname = "readma-cli";
     version = "2.11.0";
-    denoDepsHash = "sha256-yeLwWUwItusIf4eId/WELYe03fIa8yK72BouGTeRvQU=";
+    denoDepsHash = "sha256-8aDLhxOWvZ+G0IiN140KordhR3Y1hW1/AuJvZEbG8nc=";
     src = fetchFromGitHub {
       owner = "elcoosp";
       repo = "readma";
@@ -23,7 +23,7 @@
   fresh-init-cli-linux = buildDenoPackage {
     pname = "fresh-init-cli";
     version = "";
-    denoDepsHash = "sha256-tHXBYYbUCVFNdwx2gldFBh9ZtibI/2kAP3XFOLDQkyw=";
+    denoDepsHash = "sha256-X/qR84QbLFBwAYW52xZARa1UnuayE5pOklRrN+ufraQ=";
     src = fetchFromGitHub {
       owner = "denoland";
       repo = "fresh";
@@ -37,7 +37,7 @@
   invidious-companion-cli-linux = buildDenoPackage {
     pname = "invidious-companion-cli";
     version = "";
-    denoDepsHash = "sha256-BEC3Ztu0xwAXnTfD5tjqWc5nkcGm6GW2OmECqOvo8Is=";
+    denoDepsHash = "sha256-ckPHZvMYcx51uROi1yftS6d13/Rp0CCrpbG8DmdM7UI=";
     src = fetchFromGitHub {
       owner = "iv-org";
       repo = "invidious-companion";
diff --git a/pkgs/test/build-deno-package/workspaces/default.nix b/pkgs/test/build-deno-package/workspaces/default.nix
index 3d751cc6d248..25f42238b922 100644
--- a/pkgs/test/build-deno-package/workspaces/default.nix
+++ b/pkgs/test/build-deno-package/workspaces/default.nix
@@ -3,7 +3,7 @@ rec {
   sub1 = buildDenoPackage {
     pname = "test-deno-build-workspaces-sub1";
     version = "0.1.0";
-    denoDepsHash = "sha256-/Ye62fygYPHwoB663YcXTywdl51ZIZpPqF8GiFB7/A0=";
+    denoDepsHash = "sha256-vjAGpKIcrnjs0cvtMT6vnBGbx9ChB4IZzQf/UAXPzEM=";
     src = nix-gitignore.gitignoreSource [ ] ./.;
     denoWorkspacePath = "./sub1";
     extraTaskFlags = [
