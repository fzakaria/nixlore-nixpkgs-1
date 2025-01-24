From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bun: init configHook and fetchDeps;
Date: Fri, 24 Jan 2025 04:52:22 +0000
Message-ID: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299/commits/b9418dc9e31855fe228fea0da2d7dee4b0cf2bf9
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Winter <winter@winter.cafe>
Co-authored-by: Seth Flynn <getchoo@tuta.io>
Co-authored-by: kuflierl <41301536+kuflierl@users.noreply.github.com>

Assisted-by: qwen/qwen3-coder-30b-a3b-instruct
Assisted-by: z-ai/glm-5.3-flash
---
 .../javascript.section.md                     |  156 +++
 doc/redirects.json                            |   15 +
 pkgs/by-name/bu/bun/hooks/.gitignore          |    1 +
 pkgs/by-name/bu/bun/hooks/Cargo.lock          | 1046 +++++++++++++++++
 pkgs/by-name/bu/bun/hooks/Cargo.toml          |   15 +
 pkgs/by-name/bu/bun/hooks/bun-config-hook.sh  |   55 +
 pkgs/by-name/bu/bun/hooks/default.nix         |  113 ++
 pkgs/by-name/bu/bun/hooks/src/main.rs         |  584 +++++++++
 pkgs/by-name/bu/bun/package.nix               |    7 +
 9 files changed, 1992 insertions(+)
 create mode 100644 pkgs/by-name/bu/bun/hooks/.gitignore
 create mode 100644 pkgs/by-name/bu/bun/hooks/Cargo.lock
 create mode 100644 pkgs/by-name/bu/bun/hooks/Cargo.toml
 create mode 100644 pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
 create mode 100644 pkgs/by-name/bu/bun/hooks/default.nix
 create mode 100644 pkgs/by-name/bu/bun/hooks/src/main.rs

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index eb4e5587a3b1..9627b32b3a08 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -501,6 +501,162 @@ Version 3 is the minimum supported value. Versions 1 and 2 were removed in the 2
 - 4: [Dump SQLite database to an SQL file](https://github.com/NixOS/nixpkgs/pull/522703)
 - 5: [Keep virtual store materializations out of the archived store](https://github.com/NixOS/nixpkgs/pull/565315)
 
+### Bun {#javascript-bun}
+
+Bun based projects use a `bun.lock` file instead of a `package-lock.json` to pin dependencies. Nixpkgs provides a hooks below to for install dependencies via `bun.configHook`, which configures the project to install dependencies through `bunDeps` before building the project.
+
+```nix
+{
+  stdenv,
+  bun,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "foo";
+  version = "0-unstable-1980-01-01";
+
+  src = {
+    # ...
+  };
+
+  nativeBuildInputs = [
+    bun.configHook
+  ];
+
+  bunDeps = bun.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "..."; # clear this and generate a new one
+  };
+})
+```
+
+`bun.configHook` supports additional flags to `bun install` via `bunInstallFlags`
+
+```nix
+{
+  stdenv,
+  bun,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "foo";
+  version = "0-unstable-1980-01-01";
+
+  src = {
+    # ...
+  };
+
+  bunInstallFlags = [ "--shamefully-hoist" ];
+
+  bunDeps = bun.fetchDeps {
+    inherit (finalAttrs) bunInstallFlags;
+  };
+})
+```
+
+
+#### Dealing with `sourceRoot` {#javascript-bun-sourceRoot}
+
+If the bun project is in a subdirectory, you can just define `sourceRoot` or `setSourceRoot` for `fetchDeps`.
+If `sourceRoot` is different between the parent derivation and `fetchDeps`, you will have to set `bunRoot` to effectively be the same location as it is in `fetchDeps`.
+
+Assuming the following directory structure, we can define `sourceRoot` and `bunRoot` as follows:
+
+```
+.
+├── frontend
+│   ├── ...
+│   ├── package.json
+│   └── bun.lock
+└── ...
+```
+
+```nix
+{
+  #...
+  bunDeps = bun.fetchDeps {
+    #...
+    sourceRoot = "${finalAttrs.src.name}/frontend";
+  };
+
+  # by default the working directory is the extracted source
+  bunRoot = "frontend";
+}
+```
+
+#### Bun workspaces {#javascript-bun-workspaces}
+
+If you need to use a Bun workspace for your project, then set `bunWorkspaces = [ "<workspace project name 1>" "<workspace project name 2>" ]`, etc, in your `bun.fetchDeps` call,
+which will make Bun only install dependencies for those workspace packages.
+
+For example:
+
+```nix
+{
+  #...
+  bunWorkspaces = [ "@astrojs/language-server" ];
+  bunDeps = bun.fetchDeps {
+    inherit (finalAttrs) bunWorkspaces;
+    #...
+  };
+}
+```
+
+The above would make `bun.fetchDeps` call only install dependencies for the `@astrojs/language-server` workspace package.
+Note that you do not need to set `sourceRoot` to make this work.
+
+In such cases, you'd want to use `bun --filter=<bun workspace name> build` to build your project, as `npmHooks.npmBuildHook` probably won't work. A `buildPhase` based on the following example will probably fit most workspace projects:
+
+```nix
+{
+  buildPhase = ''
+    runHook preBuild
+
+    bun --filter=@astrojs/language-server build
+
+    runHook postBuild
+  '';
+}
+```
+
+#### Dealing with CPU/OS specific dependencies {#javascript-bun-oscpu}
+
+Some bun dependencies may require OS or CPU architecture specific dependency variations. With the `os` and `cpu` attributes in `fetchDeps`, you can specify which to fetch. By default the fetcher will get all CPU architectures for linux, darwin and freebsd.
+
+For example: if your package is linux x86-64 and aarch64 only, you could do the following:
+
+```nix
+{
+  #...
+  bunDeps = bun.fetchDeps {
+    #...
+    os = [ "linux" ];
+    cpu = [
+      "x64"
+      "arm64"
+    ];
+  };
+}
+```
+
+#### Additional Bun Commands and settings {#javascript-bun-extraCommands}
+
+If you require changing a Bun configuration setting (such as `--dry-run` or similar),
+set `preBunInstall` to the right commands to run. For example:
+
+```nix
+{
+  preBunInstall = ''
+    --dry-run
+  '';
+  bunDeps = bun.fetchDeps {
+    inherit (finalAttrs) preBunInstall;
+    #...
+  };
+}
+```
+
+In this example, `preBunInstall` will be run by both `bun.configHook` and by the `bun.fetchDeps` builder.
+
 ### Yarn {#javascript-yarn}
 
 Yarn-based projects use a `yarn.lock` file instead of a `package-lock.json` to pin dependencies.
diff --git a/doc/redirects.json b/doc/redirects.json
index ae323013a2f7..ca30ee612b14 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -4000,6 +4000,21 @@
   "javascript-pnpm-fetcherVersion-versionHistory": [
     "index.html#javascript-pnpm-fetcherVersion-versionHistory"
   ],
+  "javascript-bun": [
+    "index.html#javascript-bun"
+  ],
+  "javascript-bun-sourceRoot": [
+    "index.html#javascript-bun-sourceRoot"
+  ],
+  "javascript-bun-workspaces": [
+    "index.html#javascript-bun-workspaces"
+  ],
+  "javascript-bun-oscpu": [
+    "index.html#javascript-bun-oscpu"
+  ],
+  "javascript-bun-extraCommands": [
+    "index.html#javascript-bun-extraCommands"
+  ],
   "javascript-yarn": [
     "index.html#javascript-yarn"
   ],
diff --git a/pkgs/by-name/bu/bun/hooks/.gitignore b/pkgs/by-name/bu/bun/hooks/.gitignore
new file mode 100644
index 000000000000..eb5a316cbd19
--- /dev/null
+++ b/pkgs/by-name/bu/bun/hooks/.gitignore
@@ -0,0 +1 @@
+target
diff --git a/pkgs/by-name/bu/bun/hooks/Cargo.lock b/pkgs/by-name/bu/bun/hooks/Cargo.lock
new file mode 100644
index 000000000000..915de9be6084
--- /dev/null
+++ b/pkgs/by-name/bu/bun/hooks/Cargo.lock
@@ -0,0 +1,1046 @@
+# This file is automatically @generated by Cargo.
+# It is not intended for manual editing.
+version = 4
+
+[[package]]
+name = "anyhow"
+version = "1.0.104"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "330a5ed07fa54e4702c9d6c4174f74427fc0ef6e214bbd677ae50a5099946470"
+
+[[package]]
+name = "async-channel"
+version = "2.5.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "924ed96dd52d1b75e9c1a3e6275715fd320f5f9439fb5a4a11fa51f4221158d2"
+dependencies = [
+ "concurrent-queue",
+ "event-listener-strategy",
+ "futures-core",
+ "pin-project-lite",
+]
+
+[[package]]
+name = "bitflags"
+version = "2.13.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "b588b76d00fde79687d7646a9b5bdf3cc0f655e0bbd080335a95d7e96f3587da"
+
+[[package]]
+name = "block-buffer"
+version = "0.10.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "3078c7629b62d3f0439517fa394996acacc5cbc91c5a20d8c658e77abd503a71"
+dependencies = [
+ "generic-array",
+]
+
+[[package]]
+name = "bytes"
+version = "1.12.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "fc652a48c352aef3ea3aed32080501cf3ef6ed5da78602a020c991775b0aff04"
+
+[[package]]
+name = "castaway"
+version = "0.2.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "dec551ab6e7578819132c713a93c022a05d60159dc86e7a7050223577484c55a"
+dependencies = [
+ "rustversion",
+]
+
+[[package]]
+name = "cc"
+version = "1.4.5"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "005ec2760ca554fae18df7a11195552ec576cd665632a881bc011d5bb2fd4d80"
+dependencies = [
+ "find-msvc-tools",
+ "shlex",
+]
+
+[[package]]
+name = "cfg-if"
+version = "1.0.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "9330f8b2ff13f34540b44e946ef35111825727b38d33286ef986142615121801"
+
+[[package]]
+name = "concurrent-queue"
+version = "2.5.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "4ca0197aee26d1ae37445ee532fefce43251d24cc7c166799f4d46817f1d3973"
+dependencies = [
+ "crossbeam-utils",
+]
+
+[[package]]
+name = "cpufeatures"
+version = "0.2.17"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "59ed5838eebb26a2bb2e58f6d5b5316989ae9d08bab10e0e6d103e656d1b0280"
+dependencies = [
+ "libc",
+]
+
+[[package]]
+name = "crossbeam-deque"
+version = "0.8.8"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "622f3fc73690be383c7214310406f28a90e6edeadc3cea882f9d71e495b9711a"
+dependencies = [
+ "crossbeam-epoch",
+ "crossbeam-utils",
+]
+
+[[package]]
+name = "crossbeam-epoch"
+version = "0.9.21"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "dc74980687109a3b14c72fd458107bf0baa1da1a1a805e178d15501ba9b86d9d"
+dependencies = [
+ "crossbeam-utils",
+]
+
+[[package]]
+name = "crossbeam-utils"
+version = "0.8.23"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "a31eee39dddec8330830986fcd7625edb5a24ec90ea038215273bbc3adb08ac6"
+
+[[package]]
+name = "crypto-common"
+version = "0.1.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "78c8292055d1c1df0cce5d180393dc8cce0abec0a7102adb6c7b1eef6016d60a"
+dependencies = [
+ "generic-array",
+ "typenum",
+]
+
+[[package]]
+name = "curl"
+version = "0.4.50"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "3a45ee8994e5307cb4c60cfc1c20bf7263ffb771ddc135c9f768a14bcbc15b09"
+dependencies = [
+ "curl-sys",
+ "libc",
+ "openssl-probe",
+ "openssl-sys",
+ "schannel",
+ "socket2",
+ "windows-sys",
+]
+
+[[package]]
+name = "curl-sys"
+version = "0.4.90+curl-8.21.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "97799a0d220bfb3361e0fe4936966ff8c4b24d65c3f06dfc70d7b680b44e7897"
+dependencies = [
+ "cc",
+ "libc",
+ "libz-sys",
+ "openssl-sys",
+ "pkg-config",
+ "vcpkg",
+ "windows-sys",
+]
+
+[[package]]
+name = "data-encoding"
+version = "2.11.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "4583a4551df46e2792f82ceeac45e850d2e2d5debba0b91f102385cda5b11f06"
+
+[[package]]
+name = "digest"
+version = "0.10.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "9ed9a281f7bc9b7576e61468ba615a66a5c8cfdff42420a70aa82701a3b1e292"
+dependencies = [
+ "block-buffer",
+ "crypto-common",
+]
+
+[[package]]
+name = "displaydoc"
+version = "0.2.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "c6232dd377dcc64799954cbd3a9bb882e9cdc1308ccd87b1c098f1fb2eaf82a8"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "syn 3.0.5",
+]
+
+[[package]]
+name = "either"
+version = "1.18.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "252afb9ae5eaa683babdc6a068b3f5726eb19e05070c731f9b2a23a7c3e8ed34"
+
+[[package]]
+name = "errno"
+version = "0.3.14"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "39cab71617ae0d63f51a36d69f866391735b51691dbda63cf6f96d042b63efeb"
+dependencies = [
+ "libc",
+ "windows-sys",
+]
+
+[[package]]
+name = "event-listener"
+version = "5.4.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "5a23add41df1562121a9393cb065eab5146a1242410f23a644851e90cfd669d2"
+dependencies = [
+ "parking",
+ "pin-project-lite",
+]
+
+[[package]]
+name = "event-listener-strategy"
+version = "0.5.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "8be9f3dfaaffdae2972880079a491a1a8bb7cbed0b8dd7a347f668b4150a3b93"
+dependencies = [
+ "event-listener",
+ "pin-project-lite",
+]
+
+[[package]]
+name = "fastrand"
+version = "2.5.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "da7c62ceae207dd37ea5b845da6a0696c799f85e97da1ab5b7910be3c1c80223"
+
+[[package]]
+name = "find-msvc-tools"
+version = "0.1.12"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "3e0f1c7c3a72c66fd80abe965175f7523475c0489a87d3ff9d6e8c87d87a9d2d"
+
+[[package]]
+name = "fnv"
+version = "1.0.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "3f9eec918d3f24069decb9af1554cad7c880e2da24a9afd88aca000531ab82c1"
+
+[[package]]
+name = "form_urlencoded"
+version = "1.2.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "cb4cb245038516f5f85277875cdaa4f7d2c9a0fa0468de06ed190163b1581fcf"
+dependencies = [
+ "percent-encoding",
+]
+
+[[package]]
+name = "futures-core"
+version = "0.3.34"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "92d699e522242e69e3003b94ecc1f960f3a5e015aa7c5d7486e65ad01dd94f5e"
+
+[[package]]
+name = "futures-io"
+version = "0.3.34"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "53c0fa8157de1303bfffdaa1cc2a673bfffb60102f76b0ef4441659124373fed"
+
+[[package]]
+name = "futures-lite"
+version = "2.6.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f78e10609fe0e0b3f4157ffab1876319b5b0db102a2c60dc4626306dc46b44ad"
+dependencies = [
+ "fastrand",
+ "futures-core",
+ "futures-io",
+ "parking",
+ "pin-project-lite",
+]
+
+[[package]]
+name = "generic-array"
+version = "0.14.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "85649ca51fd72272d7821adaf274ad91c288277713d9c18820d8499a7ff69e9a"
+dependencies = [
+ "typenum",
+ "version_check",
+]
+
+[[package]]
+name = "hermit-abi"
+version = "0.5.3"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "e17592d60ebacc7d5e169f4663c5f84f9161cc90328abcfe8456f41e4dfcb284"
+
+[[package]]
+name = "http"
+version = "0.2.12"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "601cbb57e577e2f5ef5be8e7b83f0f63994f25aa94d673e54a92d5c516d101f1"
+dependencies = [
+ "bytes",
+ "fnv",
+ "itoa",
+]
+
+[[package]]
+name = "icu_collections"
+version = "2.3.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "fa68d21081c4a05d5a901a1c62add574c77048b6a1c67be3b50ce0b60d4ca513"
+dependencies = [
+ "displaydoc",
+ "potential_utf",
+ "utf8_iter",
+ "yoke",
+ "zerofrom",
+ "zerovec",
+]
+
+[[package]]
+name = "icu_locale_core"
+version = "2.3.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "d56e28588da92eee5c3201a6eff33fabdd49b62269c8938d4ff050ce4d900deb"
+dependencies = [
+ "displaydoc",
+ "litemap",
+ "tinystr",
+ "writeable",
+ "zerovec",
+]
+
+[[package]]
+name = "icu_normalizer"
+version = "2.3.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "12f9cf5f235641ed274641dd81c3f28d870e276763d0797aeeab72317b1c646f"
+dependencies = [
+ "icu_collections",
+ "icu_normalizer_data",
+ "icu_properties",
+ "icu_provider",
+ "smallvec",
+ "zerovec",
+]
+
+[[package]]
+name = "icu_normalizer_data"
+version = "2.3.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "1563da1ed3e0b3bf3d74c9b85917ac9c56464d2f57242270c09c9e752f8021a0"
+
+[[package]]
+name = "icu_properties"
+version = "2.3.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "7e7ca276ad3145661a65914e6daf131ca5120cd3dcee8f8f3214b8875184a148"
+dependencies = [
+ "displaydoc",
+ "icu_collections",
+ "icu_locale_core",
+ "icu_properties_data",
+ "icu_provider",
+ "zerotrie",
+ "zerovec",
+]
+
+[[package]]
+name = "icu_properties_data"
+version = "2.3.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "e590f038c1464a96894fd6d10127e90a8be4509f56ff7ecef851b15cee0b7caa"
+
+[[package]]
+name = "icu_provider"
+version = "2.3.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "d27bbb9d3abbefac45d55f647c9de1d44aafcd1186eb91879afef17c396c3e73"
+dependencies = [
+ "displaydoc",
+ "icu_locale_core",
+ "writeable",
+ "yoke",
+ "zerofrom",
+ "zerotrie",
+ "zerovec",
+]
+
+[[package]]
+name = "idna"
+version = "1.1.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "3b0875f23caa03898994f6ddc501886a45c7d3d62d04d2d90788d47be1b1e4de"
+dependencies = [
+ "idna_adapter",
+ "smallvec",
+ "utf8_iter",
+]
+
+[[package]]
+name = "idna_adapter"
+version = "1.2.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "cb68373c0d6620ef8105e855e7745e18b0d00d3bdb07fb532e434244cdb9a714"
+dependencies = [
+ "icu_normalizer",
+ "icu_properties",
+]
+
+[[package]]
+name = "isahc"
+version = "1.8.3"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "fbce0b6b4f5c50b8e014e227d51ddf721558308566b4f6ba608abcea4d272cce"
+dependencies = [
+ "async-channel",
+ "castaway",
+ "crossbeam-utils",
+ "curl",
+ "curl-sys",
+ "event-listener",
+ "futures-lite",
+ "http",
+ "log",
+ "polling",
+ "slab",
+ "sluice",
+ "tracing",
+ "tracing-futures",
+ "url",
+ "waker-fn",
+]
+
+[[package]]
+name = "itoa"
+version = "1.0.18"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "8f42a60cbdf9a97f5d2305f08a87dc4e09308d1276d28c869c684d7777685682"
+
+[[package]]
+name = "json5"
+version = "0.4.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "96b0db21af676c1ce64250b5f40f3ce2cf27e4e47cb91ed91eb6fe9350b430c1"
+dependencies = [
+ "pest",
+ "pest_derive",
+ "serde",
+]
+
+[[package]]
+name = "libc"
+version = "0.2.189"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "3eaf3ede3fee6db1a4c2ee091bf8a8b4dccdc6d17f656fb07896ee72867612f2"
+
+[[package]]
+name = "libz-sys"
+version = "1.1.29"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "85bc9657773828b90eeb625adff10eeac83cc21bbfd8e23a03eaa8a33c9e28d9"
+dependencies = [
+ "cc",
+ "libc",
+ "pkg-config",
+ "vcpkg",
+]
+
+[[package]]
+name = "linux-raw-sys"
+version = "0.12.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "32a66949e030da00e8c7d4434b251670a91556f4144941d37452769c25d58a53"
+
+[[package]]
+name = "litemap"
+version = "0.8.3"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "47d9d19d1d6efa0109d2f65ff4c85cddd50bd572e5a00127ab10987290bcefae"
+
+[[package]]
+name = "log"
+version = "0.4.34"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f9f8bd3e56ce4dfc153cf470fffbfa98c7620958b312ca5c3a4b8d5181fd13c6"
+
+[[package]]
+name = "memchr"
+version = "2.8.3"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "cf8baf1c55e62ffcace7a9f06f4bd9cd3f0c4beb022d3b367256b91b87513d98"
+
+[[package]]
+name = "once_cell"
+version = "1.21.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "9f7c3e4beb33f85d45ae3e3a1792185706c8e16d043238c593331cc7cd313b50"
+
+[[package]]
+name = "openssl-probe"
+version = "0.1.6"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "d05e27ee213611ffe7d6348b942e8f942b37114c00cc03cec254295a4a17852e"
+
+[[package]]
+name = "openssl-sys"
+version = "0.9.117"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "b47e7e6bb2c38cd930d25a23b40fa52e068c10e85f3e03a7f5ba5aaca5713695"
+dependencies = [
+ "cc",
+ "libc",
+ "pkg-config",
+ "vcpkg",
+]
+
+[[package]]
+name = "parking"
+version = "2.2.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f38d5652c16fde515bb1ecef450ab0f6a219d619a7274976324d5e377f7dceba"
+
+[[package]]
+name = "percent-encoding"
+version = "2.3.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "9b4f627cb1b25917193a259e49bdad08f671f8d9708acfd5fe0a8c1455d87220"
+
+[[package]]
+name = "pest"
+version = "2.9.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "6d45aeb61b4bf818e12d4205f2466f8c4748f85f4fce0146d1c03d69d753f0ad"
+dependencies = [
+ "memchr",
+ "ucd-trie",
+]
+
+[[package]]
+name = "pest_derive"
+version = "2.9.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "89cc5a242e25ed4e7704d0be240f2cfbe20a8c27e7e252d94835be93d92dc39f"
+dependencies = [
+ "pest",
+ "pest_generator",
+]
+
+[[package]]
+name = "pest_generator"
+version = "2.9.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "7abf21475cc3820fe4b2ca2dc2142902f67a02189f3b5b3a229f4febc01a43e5"
+dependencies = [
+ "pest",
+ "pest_meta",
+ "proc-macro2",
+ "quote",
+ "syn 2.0.119",
+]
+
+[[package]]
+name = "pest_meta"
+version = "2.9.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "adba4db388f687393c18c51348d44a41d870ca9df71a2c98172ea3035dc6936e"
+dependencies = [
+ "pest",
+]
+
+[[package]]
+name = "pin-project"
+version = "1.1.13"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "2466b2336ed02bcdca6b294417127b90ec92038d1d5c4fbeac971a922e0e0924"
+dependencies = [
+ "pin-project-internal",
+]
+
+[[package]]
+name = "pin-project-internal"
+version = "1.1.13"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "c96395f0a926bc13b1c17622aaddda1ecb55d49c8f1bf9777e4d877800a43f8b"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "syn 2.0.119",
+]
+
+[[package]]
+name = "pin-project-lite"
+version = "0.2.17"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "a89322df9ebe1c1578d689c92318e070967d1042b512afbe49518723f4e6d5cd"
+
+[[package]]
+name = "pkg-config"
+version = "0.3.34"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f6b464fbc74e149a392436b17d523f769e057cb6877f6a5c4618bc6f11800548"
+
+[[package]]
+name = "polling"
+version = "3.11.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "5d0e4f59085d47d8241c88ead0f274e8a0cb551f3625263c05eb8dd897c34218"
+dependencies = [
+ "cfg-if",
+ "concurrent-queue",
+ "hermit-abi",
+ "pin-project-lite",
+ "rustix",
+ "windows-sys",
+]
+
+[[package]]
+name = "potential_utf"
+version = "0.1.6"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "d83eb9bc6d8e5cf568e7a1101d60ee05e81ed50ea106026f3d18deeb046d7661"
+dependencies = [
+ "zerovec",
+]
+
+[[package]]
+name = "prefetch-bun-deps"
+version = "0.1.0"
+dependencies = [
+ "anyhow",
+ "data-encoding",
+ "isahc",
+ "json5",
+ "rayon",
+ "serde",
+ "serde_json",
+ "sha1",
+ "sha2",
+]
+
+[[package]]
+name = "proc-macro2"
+version = "1.0.107"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "985e7ec9bb745e6ce6535b544d84d6cd6f7ad8bd711c398938ae983b91a766d9"
+dependencies = [
+ "unicode-ident",
+]
+
+[[package]]
+name = "quote"
+version = "1.0.47"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "1fbf4db142a473a8d80c26bbf18454ed458bf8d26c8219c331daecfdbd079001"
+dependencies = [
+ "proc-macro2",
+]
+
+[[package]]
+name = "rayon"
+version = "1.12.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "fb39b166781f92d482534ef4b4b1b2568f42613b53e5b6c160e24cfbfa30926d"
+dependencies = [
+ "either",
+ "rayon-core",
+]
+
+[[package]]
+name = "rayon-core"
+version = "1.13.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "22e18b0f0062d30d4230b2e85ff77fdfe4326feb054b9783a3460d8435c8ab91"
+dependencies = [
+ "crossbeam-deque",
+ "crossbeam-utils",
+]
+
+[[package]]
+name = "rustix"
+version = "1.1.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "b6fe4565b9518b83ef4f91bb47ce29620ca828bd32cb7e408f0062e9930ba190"
+dependencies = [
+ "bitflags",
+ "errno",
+ "libc",
+ "linux-raw-sys",
+ "windows-sys",
+]
+
+[[package]]
+name = "rustversion"
+version = "1.0.23"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "cf54715a573b99ac80df0bc206da022bcd442c974952c7b9720069370852e21f"
+
+[[package]]
+name = "schannel"
+version = "0.1.29"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "91c1b7e4904c873ef0710c1f407dde2e6287de2bebc1bbbf7d430bb7cbffd939"
+dependencies = [
+ "windows-sys",
+]
+
+[[package]]
+name = "serde"
+version = "1.0.229"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "4148590afebada386688f18773da617792bf2ef03ffc1e4cbd2b1d45b023e0ba"
+dependencies = [
+ "serde_core",
+ "serde_derive",
+]
+
+[[package]]
+name = "serde_core"
+version = "1.0.229"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "67dca2c9c51e58a4791a4b1ed58308b39c64224d349a935ab5039aa360942a48"
+dependencies = [
+ "serde_derive",
+]
+
+[[package]]
+name = "serde_derive"
+version = "1.0.229"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "syn 3.0.5",
+]
+
+[[package]]
+name = "serde_json"
+version = "1.0.151"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "c841b55ecdae098c80dcae9cf767f6f8a0c2cdb3416bbef72181df4d0fe73f14"
+dependencies = [
+ "itoa",
+ "memchr",
+ "serde",
+ "serde_core",
+ "zmij",
+]
+
+[[package]]
+name = "sha1"
+version = "0.10.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "a978451301f4db1d02937a4ab3ccce137717b81826e79b7d49ffe3244a13c3b8"
+dependencies = [
+ "cfg-if",
+ "cpufeatures",
+ "digest",
+]
+
+[[package]]
+name = "sha2"
+version = "0.10.9"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "a7507d819769d01a365ab707794a4084392c824f54a7a6a7862f8c3d0892b283"
+dependencies = [
+ "cfg-if",
+ "cpufeatures",
+ "digest",
+]
+
+[[package]]
+name = "shlex"
+version = "2.0.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f8fadd59c855ef2080decdef8ff161eb6661b86933c9d82e5ba29dc602a55aba"
+
+[[package]]
+name = "slab"
+version = "0.4.12"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "0c790de23124f9ab44544d7ac05d60440adc586479ce501c1d6d7da3cd8c9cf5"
+
+[[package]]
+name = "sluice"
+version = "0.6.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "160b744a45e8261307bcfe03c98e2f8274502207d534c9a64b675c4db1b6bd58"
+dependencies = [
+ "async-channel",
+ "futures-core",
+ "futures-io",
+]
+
+[[package]]
+name = "smallvec"
+version = "1.16.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "b9be42f50aa861c555654aa3a37f52f4b1074bacf4e48fe0ef7fa584e80f1f0f"
+
+[[package]]
+name = "socket2"
+version = "0.6.5"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "c3d1e2c7f27f8d4cb10542a02c49005dbd6e93095799d6f3be745fae9f8fedd4"
+dependencies = [
+ "libc",
+ "windows-sys",
+]
+
+[[package]]
+name = "stable_deref_trait"
+version = "1.2.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "6ce2be8dc25455e1f91df71bfa12ad37d7af1092ae736f3a6cd0e37bc7810596"
+
+[[package]]
+name = "syn"
+version = "2.0.119"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "872831b642d1a07999a962a351ed35b955ea2cfc8f3862091e2a240a84f17297"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "unicode-ident",
+]
+
+[[package]]
+name = "syn"
+version = "3.0.5"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "12df2e0110f65b775f769bb17ef989067a1d931b2eb822bd4346631eeada89f9"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "unicode-ident",
+]
+
+[[package]]
+name = "synstructure"
+version = "0.13.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "728a70f3dbaf5bab7f0c4b1ac8d7ae5ea60a4b5549c8a5914361c99147a709d2"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "syn 2.0.119",
+]
+
+[[package]]
+name = "tinystr"
+version = "0.8.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "b1e27c91459209c2986af3dcf603a5a74a4368754ce37414f59acc971167f643"
+dependencies = [
+ "displaydoc",
+ "zerovec",
+]
+
+[[package]]
+name = "tracing"
+version = "0.1.44"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "63e71662fa4b2a2c3a26f570f037eb95bb1f85397f3cd8076caed2f026a6d100"
+dependencies = [
+ "log",
+ "pin-project-lite",
+ "tracing-attributes",
+ "tracing-core",
+]
+
+[[package]]
+name = "tracing-attributes"
+version = "0.1.31"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "7490cfa5ec963746568740651ac6781f701c9c5ea257c58e057f3ba8cf69e8da"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "syn 2.0.119",
+]
+
+[[package]]
+name = "tracing-core"
+version = "0.1.36"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "db97caf9d906fbde555dd62fa95ddba9eecfd14cb388e4f491a66d74cd5fb79a"
+dependencies = [
+ "once_cell",
+]
+
+[[package]]
+name = "tracing-futures"
+version = "0.2.5"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "97d095ae15e245a057c8e8451bab9b3ee1e1f68e9ba2b4fbc18d0ac5237835f2"
+dependencies = [
+ "pin-project",
+ "tracing",
+]
+
+[[package]]
+name = "typenum"
+version = "1.20.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "b6f5e870be6c3b371b77fe0ee0bafb859fa4964b4404c27de1d380043c4dda20"
+
+[[package]]
+name = "ucd-trie"
+version = "0.1.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "2896d95c02a80c6d6a5d6e953d479f5ddf2dfdb6a244441010e373ac0fb88971"
+
+[[package]]
+name = "unicode-ident"
+version = "1.0.24"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "e6e4313cd5fcd3dad5cafa179702e2b244f760991f45397d14d4ebf38247da75"
+
+[[package]]
+name = "url"
+version = "2.5.8"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "ff67a8a4397373c3ef660812acab3268222035010ab8680ec4215f38ba3d0eed"
+dependencies = [
+ "form_urlencoded",
+ "idna",
+ "percent-encoding",
+ "serde",
+]
+
+[[package]]
+name = "utf8_iter"
+version = "1.0.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "b6c140620e7ffbb22c2dee59cafe6084a59b5ffc27a8859a5f0d494b5d52b6be"
+
+[[package]]
+name = "vcpkg"
+version = "0.2.15"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "accd4ea62f7bb7a82fe23066fb0957d48ef677f6eeb8215f372f52e48bb32426"
+
+[[package]]
+name = "version_check"
+version = "0.9.5"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "0b928f33d975fc6ad9f86c8f283853ad26bdd5b10b7f1542aa2fa15e2289105a"
+
+[[package]]
+name = "waker-fn"
+version = "1.2.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "317211a0dc0ceedd78fb2ca9a44aed3d7b9b26f81870d485c07122b4350673b7"
+
+[[package]]
+name = "windows-link"
+version = "0.2.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f0805222e57f7521d6a62e36fa9163bc891acd422f971defe97d64e70d0a4fe5"
+
+[[package]]
+name = "windows-sys"
+version = "0.61.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "ae137229bcbd6cdf0f7b80a31df61766145077ddf49416a728b02cb3921ff3fc"
+dependencies = [
+ "windows-link",
+]
+
+[[package]]
+name = "writeable"
+version = "0.6.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "3ad82d2a33cdc9674dc7465672f271e096168fcdbe0f799d9e6db8c5892679dc"
+
+[[package]]
+name = "yoke"
+version = "0.8.3"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "709fe23a0424b6a435d82152b1bd3fdfb0833487d5fa90d05d42762a9891fef5"
+dependencies = [
+ "stable_deref_trait",
+ "yoke-derive",
+ "zerofrom",
+]
+
+[[package]]
+name = "yoke-derive"
+version = "0.8.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "de844c262c8848816172cef550288e7dc6c7b7814b4ee56b3e1553f275f1858e"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "syn 2.0.119",
+ "synstructure",
+]
+
+[[package]]
+name = "zerofrom"
+version = "0.1.8"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "0ec05a11813ea801ff6d75110ad09cd0824ddba17dfe17128ea0d5f68e6c5272"
+dependencies = [
+ "zerofrom-derive",
+]
+
+[[package]]
+name = "zerofrom-derive"
+version = "0.1.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "11532158c46691caf0f2593ea8358fed6bbf68a0315e80aae9bd41fbade684a1"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "syn 2.0.119",
+ "synstructure",
+]
+
+[[package]]
+name = "zerotrie"
+version = "0.2.5"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "4ea269c3bd32f0a32c321907a2ae912ba6f4649bb0fc764a15627e99a7095a3f"
+dependencies = [
+ "displaydoc",
+ "yoke",
+ "zerofrom",
+]
+
+[[package]]
+name = "zerovec"
+version = "0.11.8"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "bb0464e17806c1d976d5cba29399c7f08e516e279e2ba493f63123b5fca67dd8"
+dependencies = [
+ "yoke",
+ "zerofrom",
+ "zerovec-derive",
+]
+
+[[package]]
+name = "zerovec-derive"
+version = "0.11.6"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "34df6fc39dbd26ddc9c10e6a2984476e13acce22e64e4487636ef494369225da"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "syn 3.0.5",
+]
+
+[[package]]
+name = "zmij"
+version = "1.0.23"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "29666d0abbfad1e3dc4dcf6144730dd3a3ab225bbbdac83319345b1b44ccfc1b"
diff --git a/pkgs/by-name/bu/bun/hooks/Cargo.toml b/pkgs/by-name/bu/bun/hooks/Cargo.toml
new file mode 100644
index 000000000000..d977c887ef35
--- /dev/null
+++ b/pkgs/by-name/bu/bun/hooks/Cargo.toml
@@ -0,0 +1,15 @@
+[package]
+name = "prefetch-bun-deps"
+version = "0.1.0"
+edition = "2024"
+
+[dependencies]
+anyhow = "1.0.104"
+data-encoding = "2.9.0"
+isahc = { version = "1.7.2", default-features = false }
+json5 = "0.4.1"
+rayon = "1.12.0"
+serde = { version = "1.0.229", features = ["derive"] }
+serde_json = "1.0.151"
+sha1 = "0.10.6"
+sha2 = "0.10.9"
diff --git a/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh b/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
new file mode 100644
index 000000000000..346049f4dddf
--- /dev/null
+++ b/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
@@ -0,0 +1,55 @@
+# shellcheck shell=bash disable=SC2164
+
+bunConfigHook() {
+    echo "Executing bunConfigHook"
+
+    if [ -n "${bunRoot-}" ]; then
+      pushd "$bunRoot"
+    fi
+
+    if [ -z "${bunDeps-}" ]; then
+      echo "Error: 'bunDeps' must be set when using bunConfigHook."
+      exit 1
+    fi
+
+    # `bunDeps` should be a tarball
+    unpackFile "$bunDeps"
+    bunDepsCopy="$(realpath "$(stripHash "$bunDeps")")"
+
+    echo "Configuring bun store"
+
+    HOME=$(mktemp -d)
+    BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+    export HOME BUN_INSTALL_CACHE_DIR
+
+    cp -Tr "$bunDepsCopy" "$BUN_INSTALL_CACHE_DIR"
+    chmod -R +w "$BUN_INSTALL_CACHE_DIR"
+
+    echo "Installing dependencies"
+    if [[ -n "$bunWorkspaces" ]]; then
+        local IFS=" "
+        for ws in $bunWorkspaces; do
+            bunInstallFlags+=("--filter=$ws")
+        done
+    fi
+
+    runHook preBunInstall
+
+    bun install \
+        --offline \
+        --ignore-scripts \
+        "${bunInstallFlags[@]}" \
+        --frozen-lockfile
+
+    echo "Patching scripts"
+
+    patchShebangs node_modules/{*,.*}
+
+    if [ -n "${bunRoot-}" ]; then
+      popd
+    fi
+
+    echo "Finished bunConfigHook"
+}
+
+postConfigureHooks+=(bunConfigHook)
diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
new file mode 100644
index 000000000000..6b625fc725e1
--- /dev/null
+++ b/pkgs/by-name/bu/bun/hooks/default.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  stdenvNoCC,
+  makeSetupHook,
+  pkg-config,
+  cacert,
+  bun,
+  curl,
+  rustPlatform,
+}:
+
+let
+  prefetch-bun-deps = rustPlatform.buildRustPackage {
+    pname = "prefetch-bun-deps";
+    version = (lib.importTOML ./Cargo.toml).package.version;
+
+    src = lib.sourceFilesBySuffices ./. [
+      ".rs"
+      ".toml"
+      ".lock"
+    ];
+
+    cargoLock.lockFile = ./Cargo.lock;
+
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ curl ];
+
+    meta = {
+      description = "Prefetch dependencies from bun (for use with `bun.fetchDeps`)";
+      mainProgram = "prefetch-bun-deps";
+      maintainers = with lib.maintainers; [ eveeifyeve ];
+      license = lib.licenses.mit;
+    };
+  };
+in
+{
+  prefetch-bun-deps = prefetch-bun-deps;
+
+  fetchDeps = lib.extendMkDerivation {
+    constructDrv = stdenvNoCC.mkDerivation;
+    excludeDrvArgNames = [
+      "hash"
+      "workspaces"
+    ];
+    extendDrvArgs =
+      _finalAttrs:
+      {
+        pname,
+        version,
+        hash ? "",
+        workspaces ? [ ],
+        ...
+      }@args:
+      let
+        hash_ =
+          if hash != "" then
+            {
+              outputHash = hash;
+            }
+          else
+            {
+              outputHash = "";
+              outputHashAlgo = "sha256";
+            };
+
+        # The fetcher downloads the whole lockfile, so workspaces do not
+        # influence the output; they are only used by `bun.configHook`.
+      in
+      {
+        name = "${pname}-${version}-bun-deps";
+
+        __structuredAttrs = true;
+        strictDeps = true;
+        enableParallelBuilding = args.enableParallelBuilding or true;
+
+        nativeBuildInputs = [ prefetch-bun-deps ] ++ (args.nativeBuildInputs or [ ]);
+
+        buildPhase = ''
+          runHook preBuild
+
+          prefetch-bun-deps "$src" "$out"
+
+          runHook postBuild
+        '';
+
+        dontInstall = true;
+        dontConfigure = true;
+        dontFixup = true;
+
+        impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+          "GIT_PROXY_COMMAND"
+          "SOCKS_SERVER"
+        ];
+
+        env.SSL_CERT_FILE =
+          if (hash == "" || hash == lib.fakeHash || hash == lib.fakeSha256 || hash == lib.fakeSha512) then
+            "${cacert}/etc/ssl/certs/ca-bundle.crt"
+          else
+            "/no-cert-file.crt";
+
+        outputHashMode = "recursive";
+      }
+      // hash_;
+  };
+
+  configHook = makeSetupHook {
+    name = "bun-config-hook";
+    propagatedBuildInputs = [
+      bun
+      prefetch-bun-deps
+    ];
+  } ./bun-config-hook.sh;
+}
diff --git a/pkgs/by-name/bu/bun/hooks/src/main.rs b/pkgs/by-name/bu/bun/hooks/src/main.rs
new file mode 100644
index 000000000000..f37afda16f12
--- /dev/null
+++ b/pkgs/by-name/bu/bun/hooks/src/main.rs
@@ -0,0 +1,584 @@
+use std::{
+    collections::{BTreeMap, HashMap},
+    env, fs,
+    io::{BufRead, BufReader, Read, Write},
+    net::{TcpListener, TcpStream},
+    path::{Path, PathBuf},
+    process,
+    sync::atomic::{AtomicUsize, Ordering},
+    thread, time::Duration,
+};
+
+use anyhow::{Context, Result, bail};
+use data_encoding::{BASE64, HEXLOWER};
+use isahc::{
+    HttpClient, ReadResponseExt,
+    config::{CaCertificate, Configurable, SslOption},
+};
+use rayon::prelude::*;
+use serde::Deserialize;
+use serde_json::{Value, json};
+use sha1::{Digest, Sha1};
+use sha2::Sha512;
+
+const REGISTRY: &str = "https://registry.npmjs.org";
+const REGISTRY_HOST_PLACEHOLDER: &str = "REGISTRY-HOST-PLACEHOLDER";
+
+fn main() -> Result<()> {
+    if let Ok(jobs) = env::var("NIX_BUILD_CORES")
+        && !jobs.is_empty()
+    {
+        rayon::ThreadPoolBuilder::new()
+            .num_threads(
+                jobs.parse()
+                    .expect("NIX_BUILD_CORES must be a whole number"),
+            )
+            .build_global()
+            .unwrap();
+    }
+
+    let args: Vec<String> = env::args().skip(1).collect();
+    match args.first().map(String::as_str) {
+        Some("--help") | Some("-h") | None => usage(),
+        // An optional `fetch` subcommand is allowed so that plain
+        // `prefetch-bun-deps <src> <out>` keeps working.
+        Some("fetch") => fetch(&args[1..]),
+        Some(_) => fetch(&args),
+    }
+}
+
+fn usage() -> ! {
+    println!("usage: prefetch-bun-deps [--filter=<workspace>]... <src> <out>");
+    println!();
+    println!(
+        "Prefetches bun dependencies as an offline npm registry mirror for usage by bun.fetchDeps."
+    );
+    process::exit(1);
+}
+
+fn fetch(args: &[String]) -> Result<()> {
+    let mut positional: Vec<PathBuf> = Vec::new();
+
+    for arg in args {
+        match arg.as_str() {
+            "--help" | "-h" => usage(),
+            _ if arg.starts_with("--filter=") => {
+                // Workspaces only matter for the install done by bunConfigHook;
+                // the lockfile contains the whole workspace tree regardless.
+            }
+            _ if arg.starts_with('-') => bail!("unknown option: {arg}"),
+            _ => positional.push(arg.into()),
+        }
+    }
+
+    let [src, out]: [PathBuf; 2] = positional.try_into().map_err(|_| {
+        anyhow::anyhow!("exactly a source directory and an output directory are required")
+    })?;
+
+    let lockfile_path = src.join("bun.lock");
+    if !lockfile_path.is_file() {
+        bail!(
+            "no bun.lock found in {}\n\n\
+             prefetch-bun-deps only supports text lockfiles. A binary bun.lockb \
+             cannot be used; make sure the project uses `bun.lock` (the default \
+             since bun 1.2).",
+            src.display()
+        );
+    }
+
+    println!("Parsing lockfile {}", lockfile_path.display());
+    let lockfile = fs::read_to_string(&lockfile_path)?;
+    let (registry_deps, tarball_deps) = parse_lockfile(&lockfile)?;
+    println!(
+        "Found {} registry packages and {} tarball packages",
+        registry_deps.len(),
+        tarball_deps.len()
+    );
+
+    fs::create_dir_all(&out)?;
+    let out = out.canonicalize()?;
+
+    let client = make_http_client()?;
+
+    // Group by package name so that every packument is only downloaded once.
+    let mut by_name: BTreeMap<&str, Vec<(&str, &str)>> = BTreeMap::new();
+    for dep in &registry_deps {
+        by_name
+            .entry(dep.name.as_str())
+            .or_default()
+            .push((dep.version.as_str(), dep.integrity.as_str()));
+    }
+
+    let progress = AtomicUsize::new(0);
+    let total = by_name.len();
+
+    by_name
+        .par_iter()
+        .try_for_each(|(name, versions)| -> Result<(), anyhow::Error> {
+        let packument = fetch_packument(&client, name)?;
+        let package_dir = out.join(name);
+        fs::create_dir_all(package_dir.join("-"))?;
+
+        let mut dists = Vec::with_capacity(versions.len());
+        for (version, integrity) in versions {
+            let dist = packument
+                .pointer(&format!("/versions/{version}/dist"))
+                .with_context(|| format!("packument for {name} has no version {version}"))?;
+            let tarball_url = dist
+                .get("tarball")
+                .and_then(Value::as_str)
+                .with_context(|| format!("packument for {name}@{version} has no tarball"))?;
+
+            let tarball = get_bytes(&client, tarball_url)
+                .with_context(|| format!("failed to download tarball {tarball_url}"))?;
+            verify_sri(&tarball, integrity)
+                .with_context(|| format!("integrity mismatch for {name}@{version}"))?;
+
+            let tarball_name = tarball_name(tarball_url);
+            fs::write(package_dir.join("-").join(tarball_name), &tarball)?;
+            dists.push((*version, *integrity, tarball_name));
+        }
+
+        let manifest = synthesize_manifest(name, &dists);
+        fs::write(package_dir.join("manifest.json"), manifest.to_string())?;
+
+        let done = progress.fetch_add(1, Ordering::SeqCst) + 1;
+        if done % 100 == 0 || done == total {
+            eprintln!("Fetched {done}/{total} packages");
+        }
+        Ok(())
+    })?;
+
+    // Group tarball dependencies by package name and fetch them in parallel.
+    let mut tarball_by_name: BTreeMap<&str, Vec<&TarballDep>> = BTreeMap::new();
+    for dep in &tarball_deps {
+        tarball_by_name.entry(dep.name.as_str()).or_default().push(dep);
+    }
+
+    tarball_by_name
+        .par_iter()
+        .try_for_each(|(name, deps)| -> Result<(), anyhow::Error> {
+            let package_dir = out.join(name);
+            fs::create_dir_all(package_dir.join("-"))?;
+
+            let mut versions = BTreeMap::new();
+            for dep in deps {
+                let tarball = get_bytes(&client, &dep.url)
+                    .with_context(|| format!("failed to download {}", dep.url))?;
+                verify_sri(&tarball, &dep.integrity)
+                    .with_context(|| format!("integrity mismatch for {}", dep.spec))?;
+
+                fs::write(package_dir.join("-").join(&dep.tarball_name), &tarball)?;
+                versions.insert(
+                    dep.version.clone(),
+                    json!({
+                        "dist": {
+                            "tarball": placeholder_url(name, &dep.tarball_name),
+                            "integrity": dep.integrity,
+                        },
+                    }),
+                );
+            }
+
+            let manifest = json!({
+                "name": name,
+                "versions": versions,
+            });
+            fs::write(package_dir.join("manifest.json"), manifest.to_string())?;
+            Ok(())
+        })?;
+
+    let packages = fs::read_dir(&out)?.count();
+    println!("Prefetched {packages} packages into {}", out.display());
+
+    Ok(())
+}
+
+#[derive(Deserialize)]
+struct BunLock {
+    #[serde(default)]
+    packages: HashMap<String, Vec<Value>>,
+}
+
+struct RegistryDep {
+    name: String,
+    version: String,
+    integrity: String,
+}
+
+/// A dependency whose tarball URL is known upfront, e.g. pinned github
+/// dependencies or `https://` tarball URLs.
+struct TarballDep {
+    spec: String,
+    name: String,
+    version: String,
+    url: String,
+    tarball_name: String,
+    integrity: String,
+}
+
+/// Splits a lockfile spec into its package name and resolution, correctly
+/// handling scoped names (`@scope/name@version`).
+fn split_spec(spec: &str) -> Option<(&str, &str)> {
+    let search_start = if let Some(rest) = spec.strip_prefix('@') {
+        rest.find('/')? + 1
+    } else {
+        0
+    };
+    let split = spec[search_start..].find('@')? + search_start;
+    Some((&spec[..split], &spec[split + 1..]))
+}
+
+fn parse_lockfile(content: &str) -> Result<(Vec<RegistryDep>, Vec<TarballDep>)> {
+    let lock: BunLock = json5::from_str(content).context("failed to parse bun.lock")?;
+
+    let mut registry_deps = Vec::new();
+    let mut tarball_deps = Vec::new();
+
+    for (key, entry) in lock.packages {
+        let Some(spec) = entry.first().and_then(Value::as_str) else {
+            bail!("lockfile entry {key:?} has no resolution spec");
+        };
+        let Some((name, resolution)) = split_spec(spec) else {
+            bail!("lockfile entry {key:?} has an unrecognised spec {spec:?}");
+        };
+        let integrity = || {
+            entry
+                .iter()
+                .filter_map(Value::as_str)
+                .find(|s| {
+                    s.starts_with("sha512-") || s.starts_with("sha384-") || s.starts_with("sha1-")
+                })
+                .with_context(|| format!("lockfile entry {spec:?} has no integrity hash"))
+                .map(str::to_owned)
+        };
+
+        if resolution.starts_with("workspace:")
+            || resolution.starts_with("link:")
+            // `file:` dependencies are stored without their prefix and
+            // resolved by bun from the project source during install.
+            || resolution.starts_with("file:")
+            || (!resolution.contains("://") && resolution.contains('/'))
+        {
+            continue;
+        } else if let Some(rest) = resolution.strip_prefix("github:") {
+            let Some((repo_path, rev)) = rest.rsplit_once('#') else {
+                bail!("github dependency {spec:?} is not pinned to a revision");
+            };
+            let Some((owner, repo)) = repo_path.split_once('/') else {
+                bail!("github dependency {spec:?} has an invalid repository");
+            };
+            // bun records the name it uses for the github tarball in the
+            // lockfile entry.
+            let tarball_name = entry
+                .iter()
+                .filter_map(Value::as_str)
+                .find(|s| !s.starts_with("sha") && *s != spec)
+                .with_context(|| format!("lockfile entry {spec:?} has no tarball name"))?
+                .to_owned();
+            tarball_deps.push(TarballDep {
+                spec: spec.to_owned(),
+                name: name.to_owned(),
+                version: resolution.to_owned(),
+                url: format!("https://codeload.github.com/{owner}/{repo}/tar.gz/{rev}"),
+                tarball_name,
+                integrity: integrity()?,
+            });
+        } else if resolution.starts_with("https://") || resolution.starts_with("http://") {
+            // The resolution itself is a tarball URL.
+            tarball_deps.push(TarballDep {
+                spec: spec.to_owned(),
+                name: name.to_owned(),
+                version: resolution.to_owned(),
+                url: resolution.to_owned(),
+                tarball_name: tarball_name(resolution).replace('/', "%2F"),
+                integrity: integrity()?,
+            });
+        } else if resolution.starts_with("npm:")
+            || resolution.starts_with("git:")
+            || resolution.starts_with("git+")
+        {
+            bail!(
+                "unsupported dependency {spec:?}\n\n\
+                 prefetch-bun-deps only supports npm registry, pinned github and \
+                 tarball URL dependencies."
+            );
+        } else {
+            registry_deps.push(RegistryDep {
+                name: name.to_owned(),
+                version: resolution.to_owned(),
+                integrity: integrity()?,
+            });
+        }
+    }
+
+    Ok((registry_deps, tarball_deps))
+}
+
+fn make_http_client() -> Result<HttpClient> {
+    let mut builder = HttpClient::builder();
+
+    // Respect SSL_CERT_FILE if the environment variable exists. When the file
+    // does not exist, assume we are downloading in a FOD and therefore do not
+    // need to check certificates, since the output is already hashed. (The
+    // same logic prefetch-npm-deps uses.)
+    if let Ok(ssl_cert_file) = env::var("SSL_CERT_FILE") {
+        if Path::new(&ssl_cert_file).exists() {
+            builder = builder.ssl_ca_certificate(CaCertificate::file(ssl_cert_file));
+        } else if env::var("outputHash").is_ok() {
+            builder = builder.ssl_options(SslOption::DANGER_ACCEPT_INVALID_CERTS);
+        }
+    }
+
+
+    Ok(builder.build()?)
+}
+
+fn get_bytes(client: &HttpClient, url: &str) -> Result<Vec<u8>> {
+    let mut last_error = None;
+    for attempt in 0..5 {
+        if attempt > 0 {
+            std::thread::sleep(Duration::from_secs(2u64 << (attempt - 1).min(3)));
+        }
+        match client.get(url) {
+            Ok(mut response) => {
+                let status = response.status();
+                if status.is_success() {
+                    return Ok(response.bytes()?);
+                }
+                bail!("request to {url} failed with status {status}");
+            }
+            Err(error) => {
+                last_error = Some(anyhow::Error::from(error));
+            }
+        }
+    }
+    Err(last_error.unwrap_or_else(|| anyhow::anyhow!("request failed")))
+        .with_context(|| format!("request to {url} failed"))
+}
+
+fn fetch_packument(client: &HttpClient, name: &str) -> Result<Value> {
+    let mut last_error = None;
+    for attempt in 0..5 {
+        if attempt > 0 {
+            std::thread::sleep(Duration::from_secs(2u64 << (attempt - 1).min(3)));
+        }
+        let request = isahc::Request::get(format!("{REGISTRY}/{}", registry_path(name)))
+            .header("Accept", "application/vnd.npm.install-v1+json")
+            .body(())
+            .with_context(|| format!("failed to build packument request for {name}"))?;
+        match client.send(request) {
+            Ok(mut response) => {
+                let status = response.status();
+                if status.is_success() {
+                    let body = response.bytes()?;
+                    return serde_json::from_slice(&body)
+                        .with_context(|| format!("failed to parse packument for {name}"));
+                }
+                bail!("packument request for {name} failed with status {status}");
+            }
+            Err(error) => {
+                last_error = Some(anyhow::Error::from(error));
+            }
+        }
+    }
+    Err(last_error.unwrap_or_else(|| anyhow::anyhow!("packument request failed")))
+        .with_context(|| format!("packument request for {name} failed"))
+}
+
+/// Scoped package names are served from nested directories, `@scope/name`
+/// becomes `<out>/@scope/name`. In URLs the inner slash is percent-encoded,
+/// matching the npm registry.
+fn registry_path(name: &str) -> String {
+    match name.strip_prefix('@') {
+        Some(rest) => format!("@{}", rest.replace('/', "%2F")),
+        None => name.to_owned(),
+    }
+}
+
+fn tarball_name(url: &str) -> &str {
+    url.rsplit('/').next().unwrap_or(url)
+}
+
+fn placeholder_url(name: &str, tarball_name: &str) -> String {
+    format!(
+        "http://{REGISTRY_HOST_PLACEHOLDER}/{}/-/{tarball_name}",
+        registry_path(name)
+    )
+}
+
+fn synthesize_manifest(name: &str, dists: &[(&str, &str, &str)]) -> Value {
+    let mut versions = BTreeMap::new();
+    for (version, integrity, tarball_name) in dists {
+        versions.insert(
+            version.to_string(),
+            json!({
+                "dist": {
+                    "tarball": placeholder_url(name, tarball_name),
+                    "integrity": integrity,
+                },
+            }),
+        );
+    }
+    json!({
+        "name": name,
+        "versions": versions,
+    })
+}
+
+fn verify_sri(data: &[u8], sri: &str) -> Result<()> {
+    let Some((algo, expected)) = sri.split_once('-') else {
+        bail!("invalid SRI: {sri:?}");
+    };
+    let expected = BASE64
+        .decode(expected.as_bytes())
+        .with_context(|| format!("invalid SRI base64 in {sri:?}"))?;
+    let computed = match algo {
+        "sha512" => Sha512::digest(data).to_vec(),
+        "sha1" => Sha1::digest(data).to_vec(),
+        _ => bail!("unsupported SRI algorithm {algo:?}"),
+    };
+    if computed != expected {
+        bail!(
+            "expected {}, got {}",
+            HEXLOWER.encode(&expected),
+            HEXLOWER.encode(&computed)
+        );
+    }
+    Ok(())
+}
+
+fn handle_connection(stream: TcpStream, root: &Path, port: u16) -> Result<()> {
+    let mut reader = BufReader::new(stream.try_clone()?);
+    let mut stream = stream;
+
+    loop {
+        let mut request_line = String::new();
+        if reader.read_line(&mut request_line)? == 0 {
+            return Ok(());
+        }
+
+        let mut parts = request_line.split_whitespace();
+        let method = parts.next().unwrap_or_default().to_owned();
+        let target = parts.next().unwrap_or_default().to_owned();
+        if method.is_empty() || target.is_empty() {
+            return Ok(());
+        }
+
+        let mut content_length = 0usize;
+        loop {
+            let mut line = String::new();
+            if reader.read_line(&mut line)? == 0 {
+                return Ok(());
+            }
+            let line = line.trim_end();
+            if line.is_empty() {
+                break;
+            }
+            if let Some(value) = line
+                .strip_prefix("Content-Length:")
+                .or_else(|| line.strip_prefix("content-length:"))
+            {
+                content_length = value.trim().parse().unwrap_or(0);
+            }
+        }
+
+        // Drain any request body.
+        if content_length > 0 {
+            let mut body = vec![0; content_length];
+            reader.read_exact(&mut body)?;
+        }
+
+        let path = target.split('?').next().unwrap_or_default();
+        let head_only = method == "HEAD";
+
+        let (status, content_type, body) = match route(root, path, port) {
+            Ok((content_type, body)) => ("200 OK", content_type, body),
+            Err(RouteError::NotFound) => (
+                "404 Not Found",
+                "text/plain".to_owned(),
+                b"not found".to_vec(),
+            ),
+            Err(RouteError::Other(error)) => {
+                eprintln!("serve: {error:#}");
+                (
+                    "500 Internal Server Error",
+                    "text/plain".to_owned(),
+                    b"error".to_vec(),
+                )
+            }
+        };
+
+        write!(
+            stream,
+            "HTTP/1.1 {status}\r\nContent-Type: {content_type}\r\nContent-Length: {}\r\nConnection: keep-alive\r\n\r\n",
+            body.len()
+        )?;
+        if !head_only {
+            stream.write_all(&body)?;
+        }
+        stream.flush()?;
+    }
+}
+
+enum RouteError {
+    NotFound,
+    Other(anyhow::Error),
+}
+
+impl From<anyhow::Error> for RouteError {
+    fn from(error: anyhow::Error) -> Self {
+        RouteError::Other(error)
+    }
+}
+
+fn route(
+    root: &Path,
+    raw_path: &str,
+    port: u16,
+) -> std::result::Result<(String, Vec<u8>), RouteError> {
+    let path = percent_decode(raw_path);
+    if path.split('/').any(|segment| segment == "..") {
+        return Err(RouteError::NotFound);
+    }
+
+    let relative = path.trim_start_matches('/');
+    if relative.is_empty() {
+        return Err(RouteError::NotFound);
+    }
+
+    let fs_path = root.join(relative);
+    if fs_path.is_dir() {
+        let manifest = fs::read(fs_path.join("manifest.json")).map_err(|_| RouteError::NotFound)?;
+        let manifest = String::from_utf8(manifest)
+            .map_err(anyhow::Error::from)?
+            .replace(REGISTRY_HOST_PLACEHOLDER, &format!("127.0.0.1:{port}"))
+            .into_bytes();
+        Ok(("application/json".to_owned(), manifest))
+    } else if fs_path.is_file() {
+        let body = fs::read(&fs_path).map_err(|error| RouteError::Other(error.into()))?;
+        Ok(("application/octet-stream".to_owned(), body))
+    } else {
+        Err(RouteError::NotFound)
+    }
+}
+
+fn percent_decode(input: &str) -> String {
+    let bytes = input.as_bytes();
+    let mut output = Vec::with_capacity(bytes.len());
+    let mut i = 0;
+    while i < bytes.len() {
+        if bytes[i] == b'%' && i + 3 <= bytes.len() {
+            if let Ok(byte) =
+                u8::from_str_radix(std::str::from_utf8(&bytes[i + 1..i + 3]).unwrap_or_default(), 16)
+            {
+                output.push(byte);
+                i += 3;
+                continue;
+            }
+        }
+        output.push(bytes[i]);
+        i += 1;
+    }
+    String::from_utf8_lossy(&output).into_owned()
+}
diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index 7e2c940ffbae..4131d86b09cf 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -14,6 +14,7 @@
   cctools,
   darwin,
   rcodesign,
+  callPackages,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -66,6 +67,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     '';
 
   passthru = {
+    inherit (callPackages ./hooks { bun = finalAttrs.finalPackage; })
+      prefetch-bun-deps
+      fetchDeps
+      configHook
+      ;
     sources = {
       "aarch64-darwin" = fetchurl {
         url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-darwin-aarch64.zip";
@@ -117,6 +123,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       jk
       thilobillerbeck
       cdmistman
+      eveeifyeve
     ];
     platforms = builtins.attrNames finalAttrs.passthru.sources;
     # Broken for Musl at 2024-01-13, tracking issue:
