From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: nixos.org/manual/nix -> nix.dev/manual/nix
Date: Sat, 17 Aug 2024 23:54:04 +0000
Message-ID: <335486.patch.0abbbd225b93@nixpkgs.nixlore.dev>
In-Reply-To: <335486@nixpkgs.nixlore.dev>
References: <335486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335486/commits/0abbbd225b93d62d869b1b35e800a91368a6ae74
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The move happened here: https://github.com/NixOS/nix.dev/pull/764

This is necessary because some redirects broke during the move.

Command used to get this result:
```
grep -rlF 'https://nixos.org/manual/nix/' ./ | xargs -I@ sed -i -e 's/https:\/\/nixos.org\/manual\/nix\/stable/https:\/\/nix.dev\/manual\/nix\/latest/g' @
```

For reviewers, here is a good way to ensure the updated links function:
```
nix-shell -p lychee --run "lychee doc/ --exclude '.*' --include 'https://nix.dev'"
```
---
 .github/PULL_REQUEST_TEMPLATE.md              |  2 +-
 CONTRIBUTING.md                               |  4 +-
 README.md                                     |  2 +-
 doc/README.md                                 |  2 +-
 doc/build-helpers.md                          |  2 +-
 doc/build-helpers/fetchers.chapter.md         | 38 +++++++++----------
 .../images/binarycache.section.md             |  4 +-
 .../images/dockertools.section.md             | 10 ++---
 doc/build-helpers/testers.chapter.md          |  2 +-
 .../trivial-build-helpers.chapter.md          | 12 +++---
 doc/interoperability/cyclonedx.md             |  6 +--
 doc/languages-frameworks/haskell.section.md   |  2 +-
 doc/languages-frameworks/index.md             |  8 ++--
 doc/languages-frameworks/python.section.md    |  2 +-
 doc/languages-frameworks/ruby.section.md      |  2 +-
 doc/manpage-urls.json                         |  4 +-
 doc/module-system/module-system.chapter.md    |  2 +-
 doc/stdenv/meta.chapter.md                    |  2 +-
 doc/stdenv/passthru.chapter.md                |  2 +-
 doc/stdenv/stdenv.chapter.md                  |  2 +-
 doc/using/overlays.chapter.md                 |  2 +-
 lib/attrsets.nix                              |  8 ++--
 lib/fileset/default.nix                       | 20 +++++-----
 lib/fixed-points.nix                          |  2 +-
 lib/lists.nix                                 |  2 +-
 lib/meta.nix                                  |  2 +-
 lib/path/README.md                            |  4 +-
 lib/path/default.nix                          | 12 +++---
 .../customizing-packages.section.md           |  2 +-
 .../running-nixos-tests.section.md            |  4 +-
 .../development/writing-modules.chapter.md    |  2 +-
 .../installation/changing-config.chapter.md   |  2 +-
 .../manual/release-notes/rl-2205.section.md   | 10 ++---
 .../manual/release-notes/rl-2211.section.md   |  2 +-
 .../manual/release-notes/rl-2305.section.md   |  2 +-
 .../manual/release-notes/rl-2311.section.md   |  4 +-
 .../manual/release-notes/rl-2405.section.md   |  2 +-
 nixos/modules/config/nix.nix                  |  2 +-
 nixos/modules/services/misc/nix-gc.nix        |  2 +-
 pkgs/README.md                                |  2 +-
 pkgs/stdenv/generic/make-derivation.nix       |  6 +--
 pkgs/test/auto-patchelf-hook/package.nix      |  2 +-
 pkgs/test/check-by-name/README.md             |  2 +-
 43 files changed, 104 insertions(+), 104 deletions(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 15741f57e6f4..41d57e809b71 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -14,7 +14,7 @@ For new packages please briefly describe the package or provide a link to its ho
   - [ ] aarch64-linux
   - [ ] x86_64-darwin
   - [ ] aarch64-darwin
-- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
+- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nix.dev/manual/nix/latest/command-ref/conf-file.html))
   - [ ] `sandbox = relaxed`
   - [ ] `sandbox = true`
 - [ ] Tested, as applicable:
diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 8d99e465cc0e..dce723a74ab6 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -52,7 +52,7 @@ This section describes in some detail how changes can be made and proposed with
 
    To avoid having to download and build potentially many derivations, at the expense of using a potentially outdated version, you can base the branch off a specific [Git commit](https://www.git-scm.com/docs/gitglossary#def_commit) instead:
    - The commit of the latest `nixpkgs-unstable` channel, available [here](https://channels.nixos.org/nixpkgs-unstable/git-revision).
-   - The commit of a local Nixpkgs downloaded using [nix-channel](https://nixos.org/manual/nix/stable/command-ref/nix-channel), available using `nix-instantiate --eval --expr '(import <nixpkgs/lib>).trivial.revisionWithDefault null'`
+   - The commit of a local Nixpkgs downloaded using [nix-channel](https://nix.dev/manual/nix/latest/command-ref/nix-channel), available using `nix-instantiate --eval --expr '(import <nixpkgs/lib>).trivial.revisionWithDefault null'`
    - If you're using NixOS, the commit of your NixOS installation, available with `nixos-version --revision`.
 
    Once you have an appropriate commit you can use it instead of `upstream/master` in the above command:
@@ -132,7 +132,7 @@ When a PR is created, it will be pre-populated with some checkboxes detailed bel
 When sandbox builds are enabled, Nix will set up an isolated environment for each build process.
 It is used to remove further hidden dependencies set by the build environment to improve reproducibility.
 This includes access to the network during the build outside of `fetch*` functions and files outside the Nix store.
-Depending on the operating system, access to other resources is blocked as well (e.g., inter-process communication is isolated on Linux); see [sandbox](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-sandbox) in the Nix manual for details.
+Depending on the operating system, access to other resources is blocked as well (e.g., inter-process communication is isolated on Linux); see [sandbox](https://nix.dev/manual/nix/latest/command-ref/conf-file#conf-sandbox) in the Nix manual for details.
 
 In pull requests for [nixpkgs](https://github.com/NixOS/nixpkgs/) people are asked to test builds with sandboxing enabled (see `Tested using sandboxing` in the pull request template) because in [Hydra](https://nixos.org/hydra/) sandboxing is also used.
 
diff --git a/README.md b/README.md
index 8b16318bfc68..c072fe2e4e3b 100644
--- a/README.md
+++ b/README.md
@@ -59,7 +59,7 @@ system, [Hydra](https://hydra.nixos.org/).
 Artifacts successfully built with Hydra are published to cache at
 https://cache.nixos.org/. When successful build and test criteria are
 met, the Nixpkgs expressions are distributed via [Nix
-channels](https://nixos.org/manual/nix/stable/package-management/channels.html).
+channels](https://nix.dev/manual/nix/latest/package-management/channels.html).
 
 # Contributing
 
diff --git a/doc/README.md b/doc/README.md
index d7a853d0ec35..c4eef504c666 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -247,7 +247,7 @@ You, as the writer of documentation, are still in charge of its content.
   :::
   ```
 
-- Use [definition lists](#definition-lists) to document function arguments, and the attributes of such arguments as well as their [types](https://nixos.org/manual/nix/stable/language/values).
+- Use [definition lists](#definition-lists) to document function arguments, and the attributes of such arguments as well as their [types](https://nix.dev/manual/nix/latest/language/values).
   For example:
 
   ```markdown
diff --git a/doc/build-helpers.md b/doc/build-helpers.md
index 010665484cfd..c4663dac30a3 100644
--- a/doc/build-helpers.md
+++ b/doc/build-helpers.md
@@ -3,7 +3,7 @@
 A build helper is a function that produces derivations.
 
 :::{.warning}
-This is not to be confused with the [`builder` argument of the Nix `derivation` primitive](https://nixos.org/manual/nix/unstable/language/derivations.html), which refers to the executable that produces the build result, or [remote builder](https://nixos.org/manual/nix/stable/advanced-topics/distributed-builds.html), which refers to a remote  machine that could run such an executable.
+This is not to be confused with the [`builder` argument of the Nix `derivation` primitive](https://nixos.org/manual/nix/unstable/language/derivations.html), which refers to the executable that produces the build result, or [remote builder](https://nix.dev/manual/nix/latest/advanced-topics/distributed-builds.html), which refers to a remote  machine that could run such an executable.
 :::
 
 Such a function is usually designed to abstract over a typical workflow for a given programming language or framework.
diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index 2167df3f1748..0196d28e50d3 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -3,14 +3,14 @@
 Building software with Nix often requires downloading source code and other files from the internet.
 To this end, we use functions that we call _fetchers_, which obtain remote sources via various protocols and services.
 
-Nix provides built-in fetchers such as [`builtins.fetchTarball`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-fetchTarball).
+Nix provides built-in fetchers such as [`builtins.fetchTarball`](https://nix.dev/manual/nix/latest/language/builtins.html#builtins-fetchTarball).
 Nixpkgs provides its own fetchers, which work differently:
 
-- A built-in fetcher will download and cache files at evaluation time and produce a [store path](https://nixos.org/manual/nix/stable/glossary#gloss-store-path).
-  A Nixpkgs fetcher will create a ([fixed-output](https://nixos.org/manual/nix/stable/glossary#gloss-fixed-output-derivation)) [derivation](https://nixos.org/manual/nix/stable/glossary#gloss-derivation), and files are downloaded at build time.
-- Built-in fetchers will invalidate their cache after [`tarball-ttl`](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-tarball-ttl) expires, and will require network activity to check if the cache entry is up to date.
+- A built-in fetcher will download and cache files at evaluation time and produce a [store path](https://nix.dev/manual/nix/latest/glossary#gloss-store-path).
+  A Nixpkgs fetcher will create a ([fixed-output](https://nix.dev/manual/nix/latest/glossary#gloss-fixed-output-derivation)) [derivation](https://nix.dev/manual/nix/latest/glossary#gloss-derivation), and files are downloaded at build time.
+- Built-in fetchers will invalidate their cache after [`tarball-ttl`](https://nix.dev/manual/nix/latest/command-ref/conf-file#conf-tarball-ttl) expires, and will require network activity to check if the cache entry is up to date.
   Nixpkgs fetchers only re-download if the specified hash changes or the store object is not available.
-- Built-in fetchers do not use [substituters](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-substituters).
+- Built-in fetchers do not use [substituters](https://nix.dev/manual/nix/latest/command-ref/conf-file#conf-substituters).
   Derivations produced by Nixpkgs fetchers will use any configured binary cache transparently.
 
 This significantly reduces the time needed to evaluate Nixpkgs, and allows [Hydra](https://nixos.org/hydra) to retain and re-distribute sources used by Nixpkgs in the [public binary cache](https://cache.nixos.org).
@@ -30,7 +30,7 @@ The following table summarises the differences:
 
 ## Caveats {#chap-pkgs-fetchers-caveats}
 
-Because Nixpkgs fetchers are fixed-output derivations, an [output hash](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-outputHash) has to be specified, usually indirectly through a `hash` attribute.
+Because Nixpkgs fetchers are fixed-output derivations, an [output hash](https://nix.dev/manual/nix/latest/language/advanced-attributes#adv-attr-outputHash) has to be specified, usually indirectly through a `hash` attribute.
 This hash refers to the derivation output, which can be different from the remote source itself!
 
 This has the following implications that you should be aware of:
@@ -135,7 +135,7 @@ Unless you understand how the fetcher you're using calculates the hash from the
    Fetchers understand both formats.
    Nixpkgs does not standardise on any one format.
 
-   You can convert between hash formats with [`nix-hash`](https://nixos.org/manual/nix/stable/command-ref/nix-hash).
+   You can convert between hash formats with [`nix-hash`](https://nix.dev/manual/nix/latest/command-ref/nix-hash).
 
 5. Extract the hash from a local source archive with `sha256sum`.
    Use `nix-prefetch-url file:///path/to/archive` if you want the custom Nix `base32` hash.
@@ -160,13 +160,13 @@ Here are security considerations for this scenario:
 []{#fetchurl}
 ## `fetchurl` {#sec-pkgs-fetchers-fetchurl}
 
-`fetchurl` returns a [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary.html#gloss-fixed-output-derivation) which downloads content from a given URL and stores the unaltered contents within the Nix store.
+`fetchurl` returns a [fixed-output derivation](https://nix.dev/manual/nix/latest/glossary.html#gloss-fixed-output-derivation) which downloads content from a given URL and stores the unaltered contents within the Nix store.
 
 It uses {manpage}`curl(1)` internally, and allows its behaviour to be modified by specifying a few attributes in the argument to `fetchurl` (see the documentation for attributes `curlOpts`, `curlOptsList`, and `netrcPhase`).
 
-The resulting [store path](https://nixos.org/manual/nix/stable/store/store-path) is determined by the hash given to `fetchurl`, and also the `name` (or `pname` and `version`) values.
+The resulting [store path](https://nix.dev/manual/nix/latest/store/store-path) is determined by the hash given to `fetchurl`, and also the `name` (or `pname` and `version`) values.
 
-If neither `name` nor `pname` and `version` are specified when calling `fetchurl`, it will default to using the [basename](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-baseNameOf) of `url` or the first element of `urls`.
+If neither `name` nor `pname` and `version` are specified when calling `fetchurl`, it will default to using the [basename](https://nix.dev/manual/nix/latest/language/builtins.html#builtins-baseNameOf) of `url` or the first element of `urls`.
 If `pname` and `version` are specified, `fetchurl` will use those values and will ignore `name`, even if it is also specified.
 
 ### Inputs {#sec-pkgs-fetchers-fetchurl-inputs}
@@ -209,7 +209,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `outputHash` (String; _optional_)
 : Hash of the derivation output of `fetchurl` in the format expected by Nix.
-  See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
+  See [the documentation on the Nix manual](https://nix.dev/manual/nix/latest/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
   :::{.note}
   It is recommended that you use the `hash` attribute instead.
@@ -221,7 +221,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `outputHashAlgo` (String; _optional_)
 : Algorithm used to generate the value specified in `outputHash`.
-  See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHashAlgo) for more information about the values it supports.
+  See [the documentation on the Nix manual](https://nix.dev/manual/nix/latest/language/advanced-attributes.html#adv-attr-outputHashAlgo) for more information about the values it supports.
 
   :::{.note}
   It is recommended that you use the `hash` attribute instead.
@@ -233,7 +233,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `sha1` (String; _optional_)
 : SHA-1 hash of the derivation output of `fetchurl` in the format expected by Nix.
-  See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
+  See [the documentation on the Nix manual](https://nix.dev/manual/nix/latest/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
   :::{.note}
   It is recommended that you use the `hash` attribute instead.
@@ -243,7 +243,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `sha256` (String; _optional_)
 : SHA-256 hash of the derivation output of `fetchurl` in the format expected by Nix.
-  See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
+  See [the documentation on the Nix manual](https://nix.dev/manual/nix/latest/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
   :::{.note}
   It is recommended that you use the `hash` attribute instead.
@@ -253,7 +253,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `sha512` (String; _optional_)
 : SHA-512 hash of the derivation output of `fetchurl` in the format expected by Nix.
-  See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
+  See [the documentation on the Nix manual](https://nix.dev/manual/nix/latest/language/advanced-attributes.html#adv-attr-outputHash) for more information about its format.
 
   :::{.note}
   It is recommended that you use the `hash` attribute instead.
@@ -285,7 +285,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
 
 `recursiveHash` (Boolean; _optional_) []{#sec-pkgs-fetchers-fetchurl-inputs-recursiveHash}
 : If set to `true`, will signal to Nix that the hash given to `fetchurl` was calculated using the `"recursive"` mode.
-  See [the documentation on the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-outputHashMode) for more information about the existing modes.
+  See [the documentation on the Nix manual](https://nix.dev/manual/nix/latest/language/advanced-attributes.html#adv-attr-outputHashMode) for more information about the existing modes.
 
   By default, `fetchurl` uses `"recursive"` mode when the `executable` attribute is set to `true`, so you don't need to specify `recursiveHash` in this case.
 
@@ -331,7 +331,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
   _Default value_: `null`.
 
 `netrcImpureEnvVars` (List of String; _optional_)
-: If specified, `fetchurl` will add these environment variable names to the list of [impure environment variables](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-impureEnvVars), which will be passed from the environment of the calling user to the builder running the `fetchurl` code.
+: If specified, `fetchurl` will add these environment variable names to the list of [impure environment variables](https://nix.dev/manual/nix/latest/language/advanced-attributes.html#adv-attr-impureEnvVars), which will be passed from the environment of the calling user to the builder running the `fetchurl` code.
 
   This is useful when used with `netrcPhase` to hide any secrets that are used in it, because the script in `netrcPhase` only needs to reference the environment variables with the secrets in them instead.
   However, note that these are called _impure_ variables for a reason:
@@ -372,7 +372,7 @@ If `pname` and `version` are specified, `fetchurl` will use those values and wil
   _Default value:_ `{}`.
 
 `preferLocalBuild` (Boolean; _optional_)
-: This is the same attribute as [defined in the Nix manual](https://nixos.org/manual/nix/stable/language/advanced-attributes.html#adv-attr-preferLocalBuild).
+: This is the same attribute as [defined in the Nix manual](https://nix.dev/manual/nix/latest/language/advanced-attributes.html#adv-attr-preferLocalBuild).
   It is `true` by default because making a remote machine download the content just duplicates network traffic (since the local machine might download the results from the derivation anyway), but this could be useful in cases where network access is restricted on local machines.
 
   _Default value:_ `true`.
@@ -519,7 +519,7 @@ See [](#chap-pkgs-fetchers-caveats) for more details on how to work with the `ha
 
 ## `fetchzip` {#sec-pkgs-fetchers-fetchzip}
 
-Returns a [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary.html#gloss-fixed-output-derivation) which downloads an archive from a given URL and decompresses it.
+Returns a [fixed-output derivation](https://nix.dev/manual/nix/latest/glossary.html#gloss-fixed-output-derivation) which downloads an archive from a given URL and decompresses it.
 
 Despite its name, `fetchzip` is not limited to `.zip` files but can also be used with [various compressed tarball formats](#tar-files) by default.
 This can extended by specifying additional attributes, see [](#ex-fetchers-fetchzip-rar-archive) to understand how to do that.
diff --git a/doc/build-helpers/images/binarycache.section.md b/doc/build-helpers/images/binarycache.section.md
index 9946603c958e..ec08acd4c4c3 100644
--- a/doc/build-helpers/images/binarycache.section.md
+++ b/doc/build-helpers/images/binarycache.section.md
@@ -3,7 +3,7 @@
 `pkgs.mkBinaryCache` is a function for creating Nix flat-file binary caches.
 Such a cache exists as a directory on disk, and can be used as a Nix substituter by passing `--substituter file:///path/to/cache` to Nix commands.
 
-Nix packages are most commonly shared between machines using [HTTP, SSH, or S3](https://nixos.org/manual/nix/stable/package-management/sharing-packages.html), but a flat-file binary cache can still be useful in some situations.
+Nix packages are most commonly shared between machines using [HTTP, SSH, or S3](https://nix.dev/manual/nix/latest/package-management/sharing-packages.html), but a flat-file binary cache can still be useful in some situations.
 For example, you can copy it directly to another machine, or make it available on a network file system.
 It can also be a convenient way to make some Nix packages available inside a container via bind-mounting.
 
@@ -13,7 +13,7 @@ The transitive closure of these derivations' outputs will be copied into the cac
 
 ::: {.note}
 This function is meant for advanced use cases.
-The more idiomatic way to work with flat-file binary caches is via the [nix-copy-closure](https://nixos.org/manual/nix/stable/command-ref/nix-copy-closure.html) command.
+The more idiomatic way to work with flat-file binary caches is via the [nix-copy-closure](https://nix.dev/manual/nix/latest/command-ref/nix-copy-closure.html) command.
 You may also want to consider [dockerTools](#sec-pkgs-dockerTools) for your containerization needs.
 :::
 
diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index 60342a9d0edc..ae247d25f914 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -100,7 +100,7 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
   See [](#ex-dockerTools-buildImage-runAsRoot) for how to work with this attribute.
 
   :::{.caution}
-  Using this attribute requires the `kvm` device to be available, see [`system-features`](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-system-features).
+  Using this attribute requires the `kvm` device to be available, see [`system-features`](https://nix.dev/manual/nix/latest/command-ref/conf-file.html#conf-system-features).
   If the `kvm` device isn't available, you should consider using [`buildLayeredImage`](#ssec-pkgs-dockerTools-buildLayeredImage) or [`streamLayeredImage`](#ssec-pkgs-dockerTools-streamLayeredImage) instead.
   Those functions allow scripts to be run as root without access to the `kvm` device.
   :::
@@ -438,7 +438,7 @@ This means that `streamLayeredImage` does not output an image into the Nix store
 You can load the result of this function in Docker with `docker image load`.
 See [](#ex-dockerTools-streamLayeredImage-hello) to see how to do that.
 
-For this function, you specify a [store path](https://nixos.org/manual/nix/stable/store/store-path) or a list of store paths to be added to the image, and the functions will automatically include any dependencies of those paths in the image.
+For this function, you specify a [store path](https://nix.dev/manual/nix/latest/store/store-path.html) or a list of store paths to be added to the image, and the functions will automatically include any dependencies of those paths in the image.
 The function will attempt to create one layer per object in the Nix store that needs to be added to the image.
 In case there are more objects to include than available layers, the function will put the most ["popular"](https://github.com/NixOS/nixpkgs/tree/release-23.11/pkgs/build-support/references-by-popularity) objects in their own layers, and group all remaining objects into a single layer.
 
@@ -802,7 +802,7 @@ See [](#ex-dockerTools-pullImage-nixprefetchdocker) for a tool that can help gat
 `sha256` (String)
 
 : The hash of the image after it is downloaded.
-  Internally, this is passed to the [`outputHash`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-outputHash) attribute of the resulting derivation.
+  Internally, this is passed to the [`outputHash`](https://nix.dev/manual/nix/latest/language/advanced-attributes#adv-attr-outputHash) attribute of the resulting derivation.
   This is needed to provide a guarantee to Nix that the contents of the image haven't changed, because Nix doesn't support the value in `imageDigest`.
 
 `finalImageName` (String; _optional_)
@@ -932,7 +932,7 @@ See [](#ex-dockerTools-exportImage-importingDocker) to understand how to do that
 
 :::{.caution}
 `exportImage` works by unpacking the given image inside a VM.
-Because of this, using this function requires the `kvm` device to be available, see [`system-features`](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-system-features).
+Because of this, using this function requires the `kvm` device to be available, see [`system-features`](https://nix.dev/manual/nix/latest/command-ref/conf-file.html#conf-system-features).
 :::
 
 ### Inputs {#ssec-pkgs-dockerTools-exportImage-inputs}
@@ -1449,7 +1449,7 @@ The environment in the image doesn't match `nix-shell` or `nix-build` exactly, a
 
 : The path to the `bash` binary to use as the shell.
   This shell is started when running the image.
-  This can be seen as an equivalent of the `NIX_BUILD_SHELL` [environment variable](https://nixos.org/manual/nix/stable/command-ref/nix-shell.html#environment-variables) for {manpage}`nix-shell(1)`.
+  This can be seen as an equivalent of the `NIX_BUILD_SHELL` [environment variable](https://nix.dev/manual/nix/latest/command-ref/nix-shell.html#environment-variables) for {manpage}`nix-shell(1)`.
 
   _Default value:_ the `bash` binary from the `bashInteractive` package.
 
diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 5c1b704655cf..eac3558728c1 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -69,7 +69,7 @@ It has two modes:
 
 - Build the returned derivation; its build process will check that internal hyperlinks are correct. This runs in the sandbox, so it will not check external hyperlinks, but it is quick and reliable.
 
-- Invoke the `.online` attribute with [`nix run`](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-run) ([experimental](https://nixos.org/manual/nix/stable/contributing/experimental-features#xp-feature-nix-command)). This runs outside the sandbox, and checks that both internal and external hyperlinks are correct.
+- Invoke the `.online` attribute with [`nix run`](https://nix.dev/manual/nix/latest/command-ref/new-cli/nix3-run) ([experimental](https://nix.dev/manual/nix/latest/contributing/experimental-features#xp-feature-nix-command)). This runs outside the sandbox, and checks that both internal and external hyperlinks are correct.
   Example:
 
   ```shell
diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 5d4ede836a1b..c2032b28ba8f 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -67,10 +67,10 @@ Nixpkgs provides the following functions for producing derivations which write t
 They are useful for creating files from Nix expression, and are all implemented as convenience wrappers around `writeTextFile`.
 
 Each of these functions will cause a derivation to be produced.
-When you coerce the result of each of these functions to a string with [string interpolation](https://nixos.org/manual/nix/stable/language/string-interpolation) or [`builtins.toString`](https://nixos.org/manual/nix/stable/language/builtins#builtins-toString), it will evaluate to the [store path](https://nixos.org/manual/nix/stable/store/store-path) of this derivation.
+When you coerce the result of each of these functions to a string with [string interpolation](https://nix.dev/manual/nix/latest/language/string-interpolation) or [`builtins.toString`](https://nix.dev/manual/nix/latest/language/builtins#builtins-toString), it will evaluate to the [store path](https://nix.dev/manual/nix/latest/store/store-path) of this derivation.
 
 :::: {.note}
-Some of these functions will put the resulting files within a directory inside the [derivation output](https://nixos.org/manual/nix/stable/language/derivations#attr-outputs).
+Some of these functions will put the resulting files within a directory inside the [derivation output](https://nix.dev/manual/nix/latest/language/derivations#attr-outputs).
 If you need to refer to the resulting files somewhere else in a Nix expression, append their path to the derivation's store path.
 
 For example, if the file destination is a directory:
@@ -241,7 +241,7 @@ Write a text file to the Nix store.
 `allowSubstitutes` (Bool, _optional_)
 
 : Whether to allow substituting from a binary cache.
-  Passed through to [`allowSubstitutes`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-allowSubstitutes) of the underlying call to `builtins.derivation`.
+  Passed through to [`allowSubstitutes`](https://nix.dev/manual/nix/latest/language/advanced-attributes#adv-attr-allowSubstitutes) of the underlying call to `builtins.derivation`.
 
   It defaults to `false`, as running the derivation's simple `builder` executable locally is assumed to be faster than network operations.
   Set it to true if the `checkPhase` step is expensive.
@@ -250,9 +250,9 @@ Write a text file to the Nix store.
 
 `preferLocalBuild` (Bool, _optional_)
 
-: Whether to prefer building locally, even if faster [remote build machines](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-substituters) are available.
+: Whether to prefer building locally, even if faster [remote build machines](https://nix.dev/manual/nix/latest/command-ref/conf-file#conf-substituters) are available.
 
-  Passed through to [`preferLocalBuild`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-preferLocalBuild) of the underlying call to `builtins.derivation`.
+  Passed through to [`preferLocalBuild`](https://nix.dev/manual/nix/latest/language/advanced-attributes#adv-attr-preferLocalBuild) of the underlying call to `builtins.derivation`.
 
   It defaults to `true` for the same reason `allowSubstitutes` defaults to `false`.
 
@@ -664,7 +664,7 @@ Deprecated. Use [`writeClosure`](#trivial-builder-writeClosure) instead.
 
 ## `writeClosure` {#trivial-builder-writeClosure}
 
-Given a list of [store paths](https://nixos.org/manual/nix/stable/glossary#gloss-store-path) (or string-like expressions coercible to store paths), write their collective [closure](https://nixos.org/manual/nix/stable/glossary#gloss-closure) to a text file.
+Given a list of [store paths](https://nix.dev/manual/nix/latest/glossary#gloss-store-path) (or string-like expressions coercible to store paths), write their collective [closure](https://nix.dev/manual/nix/latest/glossary#gloss-closure) to a text file.
 
 The result is equivalent to the output of `nix-store -q --requisites`.
 
diff --git a/doc/interoperability/cyclonedx.md b/doc/interoperability/cyclonedx.md
index 7a3dea3dbc2f..c6d448fd4cc1 100644
--- a/doc/interoperability/cyclonedx.md
+++ b/doc/interoperability/cyclonedx.md
@@ -17,8 +17,8 @@ Names and values are case-sensitive.
 
 | Namespace     | Description |
 |---------------|-------------|
-| [`nix:narinfo`](#sec-interop.cylonedx-narinfo) | Namespace for properties that are specific to how a component is stored as a [Nix archive](https://nixos.org/manual/nix/stable/glossary#gloss-nar) (NAR) in a [binary cache](https://nixos.org/manual/nix/stable/glossary#gloss-binary-cache). |
-| [`nix:fod`](#sec-interop.cylonedx-fod) | Namespace for properties that describe a [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary#gloss-fixed-output-derivation). |
+| [`nix:narinfo`](#sec-interop.cylonedx-narinfo) | Namespace for properties that are specific to how a component is stored as a [Nix archive](https://nix.dev/manual/nix/latest/glossary#gloss-nar) (NAR) in a [binary cache](https://nix.dev/manual/nix/latest/glossary#gloss-binary-cache). |
+| [`nix:fod`](#sec-interop.cylonedx-fod) | Namespace for properties that describe a [fixed-output derivation](https://nix.dev/manual/nix/latest/glossary#gloss-fixed-output-derivation). |
 
 
 ### `nix:narinfo` {#sec-interop.cylonedx-narinfo}
@@ -43,7 +43,7 @@ The `nix:narinfo` properties should be accompanied by a `nix:store_path` propert
 
 ### `nix:fod` {#sec-interop.cylonedx-fod}
 
-FOD properties describe a [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary#gloss-fixed-output-derivation).
+FOD properties describe a [fixed-output derivation](https://nix.dev/manual/nix/latest/glossary#gloss-fixed-output-derivation).
 The `nix:fod:method` property is required and must be accompanied by a `nix:store_path` property within the same property list.
 All other properties in this namespace are method-specific.
 To reproduce the build of a component the `nix:fod:method` value is resolved to an [appropriate function](#chap-pkgs-fetchers) within Nixpkgs whose arguments intersect with the given properties.
diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index e8970b2d0335..eb5eff2c0116 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -1348,4 +1348,4 @@ relevant.
 [profiling]: https://downloads.haskell.org/~ghc/latest/docs/html/users_guide/profiling.html
 [search.nixos.org]: https://search.nixos.org
 [turtle]: https://hackage.haskell.org/package/turtle
-[import-from-derivation]: https://nixos.org/manual/nix/stable/language/import-from-derivation
+[import-from-derivation]: https://nix.dev/manual/nix/latest/language/import-from-derivation
diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
index 021f4807fb22..22daf07211ea 100644
--- a/doc/languages-frameworks/index.md
+++ b/doc/languages-frameworks/index.md
@@ -8,7 +8,7 @@ Each supported language or software ecosystem has its own package set named `<la
 
   For example, search for [`haskellPackages`](https://search.nixos.org/packages?query=haskellPackages) or [`rubyPackages`](https://search.nixos.org/packages?query=rubyPackages).
 
-- Navigate attribute sets with [`nix repl`](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-repl).
+- Navigate attribute sets with [`nix repl`](https://nix.dev/manual/nix/latest/command-ref/new-cli/nix3-repl).
 
   This technique is generally useful to inspect Nix language data structures.
 
@@ -26,15 +26,15 @@ Each supported language or software ecosystem has its own package set named `<la
   ```
   :::
 
-- List all derivations on the command line with [`nix-env --query`](https://nixos.org/manual/nix/stable/command-ref/nix-env/query).
+- List all derivations on the command line with [`nix-env --query`](https://nix.dev/manual/nix/latest/command-ref/nix-env/query).
 
-  `nix-env` is the only convenient way to do that, as it will skip attributes that fail [assertions](https://nixos.org/manual/nix/stable/language/constructs#assertions), such as when a package is [marked as broken](#var-meta-broken), rather than failing the entire evaluation.
+  `nix-env` is the only convenient way to do that, as it will skip attributes that fail [assertions](https://nix.dev/manual/nix/latest/language/constructs#assertions), such as when a package is [marked as broken](#var-meta-broken), rather than failing the entire evaluation.
 
   :::{.example #example-list-haskellPackages}
 
   # List all Python packages in Nixpkgs
 
-  The following command lists all [derivations names](https://nixos.org/manual/nix/stable/language/derivations#attr-name) with their attribute path from the latest Nixpkgs rolling release (`nixpkgs-unstable`).
+  The following command lists all [derivations names](https://nix.dev/manual/nix/latest/language/derivations#attr-name) with their attribute path from the latest Nixpkgs rolling release (`nixpkgs-unstable`).
 
   ```shell-session
   $ nix-env -qaP -f '<nixpkgs>' -A pythonPackages -I nixpkgs=channel:nixpkgs-unstable
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 8992d36fb25b..85b11f515894 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -693,7 +693,7 @@ We've now seen how to create an ad-hoc temporary shell session, and how to
 create a single script with Python dependencies, but in the course of normal
 development we're usually working in an entire package repository.
 
-As explained [in the `nix-shell` section](https://nixos.org/manual/nix/stable/command-ref/nix-shell) of the Nix manual, `nix-shell` can also load an expression from a `.nix` file.
+As explained [in the `nix-shell` section](https://nix.dev/manual/nix/latest/command-ref/nix-shell) of the Nix manual, `nix-shell` can also load an expression from a `.nix` file.
 Say we want to have Python 3.11, `numpy` and `toolz`, like before,
 in an environment. We can add a `shell.nix` file describing our dependencies:
 
diff --git a/doc/languages-frameworks/ruby.section.md b/doc/languages-frameworks/ruby.section.md
index 7dede6944a3d..9e1bd1fcb9ac 100644
--- a/doc/languages-frameworks/ruby.section.md
+++ b/doc/languages-frameworks/ruby.section.md
@@ -32,7 +32,7 @@ Again, it's possible to launch the interpreter from the shell. The Ruby interpre
 
 #### Load Ruby environment from `.nix` expression {#load-ruby-environment-from-.nix-expression}
 
-As explained [in the `nix-shell` section](https://nixos.org/manual/nix/stable/command-ref/nix-shell) of the Nix manual, `nix-shell` can also load an expression from a `.nix` file.
+As explained [in the `nix-shell` section](https://nix.dev/manual/nix/latest/command-ref/nix-shell) of the Nix manual, `nix-shell` can also load an expression from a `.nix` file.
 Say we want to have Ruby, `nokogori`, and `pry`. Consider a `shell.nix` file with:
 
 ```nix
diff --git a/doc/manpage-urls.json b/doc/manpage-urls.json
index e878caf042a4..ed75da99bf30 100644
--- a/doc/manpage-urls.json
+++ b/doc/manpage-urls.json
@@ -2,7 +2,7 @@
   "gnunet.conf(5)": "https://docs.gnunet.org/latest/users/configuration.html",
   "mpd(1)": "https://mpd.readthedocs.io/en/latest/mpd.1.html",
   "mpd.conf(5)": "https://mpd.readthedocs.io/en/latest/mpd.conf.5.html",
-  "nix.conf(5)": "https://nixos.org/manual/nix/stable/command-ref/conf-file.html",
+  "nix.conf(5)": "https://nix.dev/manual/nix/latest/command-ref/conf-file.html",
 
   "portals.conf(5)": "https://github.com/flatpak/xdg-desktop-portal/blob/1.18.1/doc/portals.conf.rst.in",
 
@@ -319,7 +319,7 @@
   "group(5)": "https://man.archlinux.org/man/group.5",
   "login.defs(5)": "https://man.archlinux.org/man/login.defs.5",
   "unshare(1)": "https://man.archlinux.org/man/unshare.1.en",
-  "nix-shell(1)": "https://nixos.org/manual/nix/stable/command-ref/nix-shell.html",
+  "nix-shell(1)": "https://nix.dev/manual/nix/latest/command-ref/nix-shell.html",
   "mksquashfs(1)": "https://man.archlinux.org/man/extra/squashfs-tools/mksquashfs.1.en",
   "curl(1)": "https://curl.se/docs/manpage.html",
   "netrc(5)": "https://man.cx/netrc"
diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
index 927f66073748..0d6cb292b2d3 100644
--- a/doc/module-system/module-system.chapter.md
+++ b/doc/module-system/module-system.chapter.md
@@ -34,7 +34,7 @@ If the `class` attribute is set and non-`null`, the module system will reject `i
 
 The `class` value should be a string in lower [camel case](https://en.wikipedia.org/wiki/Camel_case).
 
-If applicable, the `class` should match the "prefix" of the attributes used in (experimental) [flakes](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-flake.html#description). Some examples are:
+If applicable, the `class` should match the "prefix" of the attributes used in (experimental) [flakes](https://nix.dev/manual/nix/latest/command-ref/new-cli/nix3-flake.html#description). Some examples are:
 
  - `nixos` as in `flake.nixosModules`
  - `nixosTest`: modules that constitute a [NixOS VM test](https://nixos.org/manual/nixos/stable/index.html#sec-nixos-tests)
diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index ddd5eb45441a..910c8ae32508 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -97,7 +97,7 @@ The name of the main binary for the package. This affects the binary `nix run` e
 
 ### `priority` {#var-meta-priority}
 
-The *priority* of the package, used by `nix-env` to resolve file name conflicts between packages. See the [manual page for `nix-env`](https://nixos.org/manual/nix/stable/command-ref/nix-env) for details. Example: `"10"` (a low-priority package).
+The *priority* of the package, used by `nix-env` to resolve file name conflicts between packages. See the [manual page for `nix-env`](https://nix.dev/manual/nix/latest/command-ref/nix-env) for details. Example: `"10"` (a low-priority package).
 
 ### `platforms` {#var-meta-platforms}
 
diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
index 142b978d5880..08cc378229e0 100644
--- a/doc/stdenv/passthru.chapter.md
+++ b/doc/stdenv/passthru.chapter.md
@@ -1,7 +1,7 @@
 # Passthru-attributes {#chap-passthru}
 []{#var-stdenv-passthru} []{#special-variables} <!-- legacy anchors -->
 
-As opposed to most other `mkDerivation` input attributes, `passthru` is not passed to the derivation's [`builder` executable](https://nixos.org/manual/nix/stable/expressions/derivations.html#attr-builder).
+As opposed to most other `mkDerivation` input attributes, `passthru` is not passed to the derivation's [`builder` executable](https://nix.dev/manual/nix/latest/expressions/derivations.html#attr-builder).
 Changing it will not trigger a rebuild – it is "passed through".
 Its value can be accessed as if it was set inside a derivation.
 
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 35330305f189..cffa939eb2ab 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -498,7 +498,7 @@ See also the section about [`passthru.tests`](#var-passthru-tests).
 
 ## Phases {#sec-stdenv-phases}
 
-`stdenv.mkDerivation` sets the Nix [derivation](https://nixos.org/manual/nix/stable/expressions/derivations.html#derivations)'s builder to a script that loads the stdenv `setup.sh` bash library and calls `genericBuild`. Most packaging functions rely on this default builder.
+`stdenv.mkDerivation` sets the Nix [derivation](https://nix.dev/manual/nix/latest/expressions/derivations.html#derivations)'s builder to a script that loads the stdenv `setup.sh` bash library and calls `genericBuild`. Most packaging functions rely on this default builder.
 
 This generic command either invokes a script at *buildCommandPath*, or a *buildCommand*, or a number of *phases*. Package builds are split into phases to make it easier to override specific parts of the build (e.g., unpacking the sources or installing the binaries).
 
diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
index 46200730f0b2..7c78a5cf587a 100644
--- a/doc/using/overlays.chapter.md
+++ b/doc/using/overlays.chapter.md
@@ -24,7 +24,7 @@ The list of overlays is determined as follows.
 
 2.  Otherwise, if the Nix path entry `<nixpkgs-overlays>` exists, we look for overlays at that path, as described below.
 
-    See the [section on `NIX_PATH`](https://nixos.org/manual/nix/stable/command-ref/env-common.html#env-NIX_PATH) in the Nix manual for more details on how to set a value for `<nixpkgs-overlays>.`
+    See the [section on `NIX_PATH`](https://nix.dev/manual/nix/latest/command-ref/env-common.html#env-NIX_PATH) in the Nix manual for more details on how to set a value for `<nixpkgs-overlays>.`
 
 3.  If one of `~/.config/nixpkgs/overlays.nix` and `~/.config/nixpkgs/overlays/` exists, then we look for overlays at that path, as described below. It is an error if both exist.
 
diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 8bb4ef972fd8..2b5cba6c52d0 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -17,7 +17,7 @@ rec {
   /**
     Return an attribute from nested attribute sets.
 
-    Nix has an [attribute selection operator `. or`](https://nixos.org/manual/nix/stable/language/operators#attribute-selection) which is sufficient for such queries, as long as the number of attributes is static. For example:
+    Nix has an [attribute selection operator `. or`](https://nix.dev/manual/nix/latest/language/operators#attribute-selection) which is sufficient for such queries, as long as the number of attributes is static. For example:
 
     ```nix
     (x.a.b or 6) == attrByPath ["a" "b"] 6 x
@@ -84,7 +84,7 @@ rec {
   /**
     Return if an attribute from nested attribute set exists.
 
-    Nix has a [has attribute operator `?`](https://nixos.org/manual/nix/stable/language/operators#has-attribute), which is sufficient for such queries, as long as the number of attributes is static. For example:
+    Nix has a [has attribute operator `?`](https://nix.dev/manual/nix/latest/language/operators#has-attribute), which is sufficient for such queries, as long as the number of attributes is static. For example:
 
     ```nix
     (x?a.b) == hasAttrByPath ["a" "b"] x
@@ -277,7 +277,7 @@ rec {
     Like `attrByPath`, but without a default value. If it doesn't find the
     path it will throw an error.
 
-    Nix has an [attribute selection operator](https://nixos.org/manual/nix/stable/language/operators#attribute-selection) which is sufficient for such queries, as long as the number of attributes is static. For example:
+    Nix has an [attribute selection operator](https://nix.dev/manual/nix/latest/language/operators#attribute-selection) which is sufficient for such queries, as long as the number of attributes is static. For example:
 
     ```nix
     x.a.b == getAttrByPath ["a" "b"] x
@@ -1096,7 +1096,7 @@ rec {
     map (name: f name attrs.${name}) (attrNames attrs);
 
   /**
-    Deconstruct an attrset to a list of name-value pairs as expected by [`builtins.listToAttrs`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-listToAttrs).
+    Deconstruct an attrset to a list of name-value pairs as expected by [`builtins.listToAttrs`](https://nix.dev/manual/nix/latest/language/builtins.html#builtins-listToAttrs).
     Each element of the resulting list is an attribute set with these attributes:
     - `name` (string): The name of the attribute
     - `value` (any): The value of the attribute
diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
index bb327226731e..af56f990623f 100644
--- a/lib/fileset/default.nix
+++ b/lib/fileset/default.nix
@@ -60,7 +60,7 @@
 
   # Implicit coercion from paths to file sets {#sec-fileset-path-coercion}
 
-  All functions accepting file sets as arguments can also accept [paths](https://nixos.org/manual/nix/stable/language/values.html#type-path) as arguments.
+  All functions accepting file sets as arguments can also accept [paths](https://nix.dev/manual/nix/latest/language/values.html#type-path) as arguments.
   Such path arguments are implicitly coerced to file sets containing all files under that path:
   - A path to a file turns into a file set containing that single file.
   - A path to a directory turns into a file set containing all files _recursively_ in that directory.
@@ -75,7 +75,7 @@
   :::{.note}
   File set coercion does _not_ add any of the files under the coerced paths to the store.
   Only the [`toSource`](#function-library-lib.fileset.toSource) function adds files to the Nix store, and only those files contained in the `fileset` argument.
-  This is in contrast to using [paths in string interpolation](https://nixos.org/manual/nix/stable/language/values.html#type-path), which does add the entire referenced path to the store.
+  This is in contrast to using [paths in string interpolation](https://nix.dev/manual/nix/latest/language/values.html#type-path), which does add the entire referenced path to the store.
   :::
 
   ## Example {#sec-fileset-path-coercion-example}
@@ -321,7 +321,7 @@ in {
       actualFileset;
 
   /**
-    Add the local files contained in `fileset` to the store as a single [store path](https://nixos.org/manual/nix/stable/glossary#gloss-store-path) rooted at `root`.
+    Add the local files contained in `fileset` to the store as a single [store path](https://nix.dev/manual/nix/latest/glossary#gloss-store-path) rooted at `root`.
 
     The result is the store path as a string-like value, making it usable e.g. as the `src` of a derivation, or in string interpolation:
     ```nix
@@ -339,8 +339,8 @@ in {
 
     `root` (Path; _required_)
 
-    : The local directory [path](https://nixos.org/manual/nix/stable/language/values.html#type-path) that will correspond to the root of the resulting store path.
-      Paths in [strings](https://nixos.org/manual/nix/stable/language/values.html#type-string), including Nix store paths, cannot be passed as `root`.
+    : The local directory [path](https://nix.dev/manual/nix/latest/language/values.html#type-path) that will correspond to the root of the resulting store path.
+      Paths in [strings](https://nix.dev/manual/nix/latest/language/values.html#type-string), including Nix store paths, cannot be passed as `root`.
       `root` has to be a directory.
 
       :::{.note}
@@ -778,7 +778,7 @@ in {
       - `name` (String): The name of the file
 
       - `type` (String, one of `"regular"`, `"symlink"` or `"unknown"`): The type of the file.
-        This matches result of calling [`builtins.readFileType`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-readFileType) on the file's path.
+        This matches result of calling [`builtins.readFileType`](https://nix.dev/manual/nix/latest/language/builtins.html#builtins-readFileType) on the file's path.
 
       - `hasExt` (String -> Bool): Whether the file has a certain file extension.
         `hasExt ext` is true only if `hasSuffix ".${ext}" name`.
@@ -942,7 +942,7 @@ in {
 
     `path`
 
-    : The [path](https://nixos.org/manual/nix/stable/language/values#type-path) to the working directory of a local Git repository.
+    : The [path](https://nix.dev/manual/nix/latest/language/values#type-path) to the working directory of a local Git repository.
       This directory must contain a `.git` file or subdirectory.
 
     # Type
@@ -979,7 +979,7 @@ in {
     The first argument allows configuration with an attribute set,
     while the second argument is the path to the Git working tree.
 
-    `gitTrackedWith` does not perform any filtering when the path is a [Nix store path](https://nixos.org/manual/nix/stable/store/store-path.html#store-path) and not a repository.
+    `gitTrackedWith` does not perform any filtering when the path is a [Nix store path](https://nix.dev/manual/nix/latest/store/store-path.html#store-path) and not a repository.
     In this way, it accommodates the use case where the expression that makes the `gitTracked` call does not reside in an actual git repository anymore,
     and has presumably already been fetched in a way that excludes untracked files.
     Fetchers with such equivalent behavior include `builtins.fetchGit`, `builtins.fetchTree` (experimental), and `pkgs.fetchgit` when used without `leaveDotGit`.
@@ -991,7 +991,7 @@ in {
     (which uses [`--cached`](https://git-scm.com/docs/git-ls-files#Documentation/git-ls-files.txt--c) by default).
 
     :::{.warning}
-    Currently this function is based on [`builtins.fetchGit`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-fetchGit)
+    Currently this function is based on [`builtins.fetchGit`](https://nix.dev/manual/nix/latest/language/builtins.html#builtins-fetchGit)
     As such, this function causes all Git-tracked files to be unnecessarily added to the Nix store,
     without being re-usable by [`toSource`](#function-library-lib.fileset.toSource).
 
@@ -1007,7 +1007,7 @@ in {
         If `true`, this is equivalent to passing the [--recurse-submodules](https://git-scm.com/docs/git-ls-files#Documentation/git-ls-files.txt---recurse-submodules) flag to `git ls-files`.
 
       `path`
-      : The [path](https://nixos.org/manual/nix/stable/language/values#type-path) to the working directory of a local Git repository.
+      : The [path](https://nix.dev/manual/nix/latest/language/values#type-path) to the working directory of a local Git repository.
         This directory must contain a `.git` file or subdirectory.
 
     # Type
diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index 2a31b44f27c1..e0b924b759af 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -12,7 +12,7 @@ rec {
 
     This section explains `fix` by refactoring from syntactic recursion to a call of `fix` instead.
 
-    For context, Nix lets you define attributes in terms of other attributes syntactically using the [`rec { }` syntax](https://nixos.org/manual/nix/stable/language/constructs.html#recursive-sets).
+    For context, Nix lets you define attributes in terms of other attributes syntactically using the [`rec { }` syntax](https://nix.dev/manual/nix/latest/language/constructs.html#recursive-sets).
 
     ```nix
     nix-repl> rec {
diff --git a/lib/lists.nix b/lib/lists.nix
index ca436d7a9c94..a99a27105348 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -340,7 +340,7 @@ rec {
     This function is strict in the result of the predicate function for each element.
     This function has O(n) complexity.
 
-    Also see [`builtins.filter`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-filter) (available as `lib.lists.filter`),
+    Also see [`builtins.filter`](https://nix.dev/manual/nix/latest/language/builtins.html#builtins-filter) (available as `lib.lists.filter`),
     which can be used instead when the index isn't needed.
 
     # Inputs
diff --git a/lib/meta.nix b/lib/meta.nix
index 65d7bf99191a..050701fa823a 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -55,7 +55,7 @@ rec {
 
 
   /**
-    Change the [symbolic name of a derivation](https://nixos.org/manual/nix/stable/language/derivations.html#attr-name).
+    Change the [symbolic name of a derivation](https://nix.dev/manual/nix/latest/language/derivations.html#attr-name).
 
     :::{.warning}
     Dependent derivations will be rebuilt when the symbolic name is changed.
diff --git a/lib/path/README.md b/lib/path/README.md
index 89eec18b1130..93c494ceb66b 100644
--- a/lib/path/README.md
+++ b/lib/path/README.md
@@ -6,7 +6,7 @@ The purpose of this library is to process [filesystem paths]. It does not read f
 It exists to support the native Nix [path value type] with extra functionality.
 
 [filesystem paths]: https://en.m.wikipedia.org/wiki/Path_(computing)
-[path value type]: https://nixos.org/manual/nix/stable/language/values.html#type-path
+[path value type]: https://nix.dev/manual/nix/latest/language/values.html#type-path
 
 As an extension of the path value type, it inherits the same intended use cases and limitations:
 - Only use paths to access files at evaluation time, such as the local project source.
@@ -20,7 +20,7 @@ Overall, this library works with two types of paths:
   A subpath refers to a specific file or directory within an absolute base directory.
   It is a stricter form of a relative path, notably [without support for `..` components][parents] since those could escape the base directory.
 
-[string value type]: https://nixos.org/manual/nix/stable/language/values.html#type-string
+[string value type]: https://nix.dev/manual/nix/latest/language/values.html#type-string
 
 This library is designed to be as safe and intuitive as possible, throwing errors when operations are attempted that would produce surprising results, and giving the expected result otherwise.
 
diff --git a/lib/path/default.nix b/lib/path/default.nix
index e6b385c0aee0..0a8e60aabc29 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -131,7 +131,7 @@ let
   # Type: [ String ] -> Bool
   #
   # Whether path components have a store path as a prefix, according to
-  # https://nixos.org/manual/nix/stable/store/store-path.html#store-path.
+  # https://nix.dev/manual/nix/latest/store/store-path.html#store-path.
   componentsHaveStorePathPrefix = components:
     # path starts with the store directory (typically /nix/store)
     listHasPrefix storeDirComponents components
@@ -151,7 +151,7 @@ in /* No rec! Add dependencies on this file at the top. */ {
     Append a subpath string to a path.
 
     Like `path + ("/" + string)` but safer, because it errors instead of returning potentially surprising results.
-    More specifically, it checks that the first argument is a [path value type](https://nixos.org/manual/nix/stable/language/values.html#type-path"),
+    More specifically, it checks that the first argument is a [path value type](https://nix.dev/manual/nix/latest/language/values.html#type-path"),
     and that the second argument is a [valid subpath string](#function-library-lib.path.subpath.isValid).
 
     Laws:
@@ -299,7 +299,7 @@ in /* No rec! Add dependencies on this file at the top. */ {
         joinRelPath components;
 
   /*
-    Split the filesystem root from a [path](https://nixos.org/manual/nix/stable/language/values.html#type-path).
+    Split the filesystem root from a [path](https://nix.dev/manual/nix/latest/language/values.html#type-path).
     The result is an attribute set with these attributes:
     - `root`: The filesystem root of the path, meaning that this directory has no parent directory.
     - `subpath`: The [normalised subpath string](#function-library-lib.path.subpath.normalise) that when [appended](#function-library-lib.path.append) to `root` returns the original path.
@@ -312,7 +312,7 @@ in /* No rec! Add dependencies on this file at the top. */ {
               (splitRoot p).root
               (splitRoot p).subpath
 
-    - Trying to get the parent directory of `root` using [`readDir`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-readDir) returns `root` itself:
+    - Trying to get the parent directory of `root` using [`readDir`](https://nix.dev/manual/nix/latest/language/builtins.html#builtins-readDir) returns `root` itself:
 
           dirOf (splitRoot p).root == (splitRoot p).root
 
@@ -347,8 +347,8 @@ in /* No rec! Add dependencies on this file at the top. */ {
     };
 
   /*
-    Whether a [path](https://nixos.org/manual/nix/stable/language/values.html#type-path)
-    has a [store path](https://nixos.org/manual/nix/stable/store/store-path.html#store-path)
+    Whether a [path](https://nix.dev/manual/nix/latest/language/values.html#type-path)
+    has a [store path](https://nix.dev/manual/nix/latest/store/store-path.html#store-path)
     as a prefix.
 
     :::{.note}
diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
index 074932b3f110..9bdfe182e0c7 100644
--- a/nixos/doc/manual/configuration/customizing-packages.section.md
+++ b/nixos/doc/manual/configuration/customizing-packages.section.md
@@ -15,7 +15,7 @@ The Nixpkgs configuration for a NixOS system is set by the {option}`nixpkgs.conf
 
 :::{.note}
 This only allows unfree software in the given NixOS configuration.
-For users invoking Nix commands such as [`nix-build`](https://nixos.org/manual/nix/stable/command-ref/nix-build), Nixpkgs is configured independently.
+For users invoking Nix commands such as [`nix-build`](https://nix.dev/manual/nix/latest/command-ref/nix-build), Nixpkgs is configured independently.
 See the [Nixpkgs manual section on global configuration](https://nixos.org/manual/nixpkgs/unstable/#chap-packageconfig) for details.
 :::
 ::::
diff --git a/nixos/doc/manual/development/running-nixos-tests.section.md b/nixos/doc/manual/development/running-nixos-tests.section.md
index b8191ebd313c..35d38b183a14 100644
--- a/nixos/doc/manual/development/running-nixos-tests.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests.section.md
@@ -22,9 +22,9 @@ $ nix-store --read-log result
 ## System Requirements {#sec-running-nixos-tests-requirements}
 
 NixOS tests require virtualization support.
-This means that the machine must have `kvm` in its [system features](https://nixos.org/manual/nix/stable/command-ref/conf-file.html?highlight=system-features#conf-system-features) list, or `apple-virt` in case of macOS.
+This means that the machine must have `kvm` in its [system features](https://nix.dev/manual/nix/latest/command-ref/conf-file.html?highlight=system-features#conf-system-features) list, or `apple-virt` in case of macOS.
 These features are autodetected locally, but `apple-virt` is only autodetected since Nix 2.19.0.
 
-Features of **remote builders** must additionally be configured manually on the client, e.g. on NixOS with [`nix.buildMachines.*.supportedFeatures`](https://search.nixos.org/options?show=nix.buildMachines.*.supportedFeatures&sort=alpha_asc&query=nix.buildMachines) or through general [Nix configuration](https://nixos.org/manual/nix/stable/advanced-topics/distributed-builds).
+Features of **remote builders** must additionally be configured manually on the client, e.g. on NixOS with [`nix.buildMachines.*.supportedFeatures`](https://search.nixos.org/options?show=nix.buildMachines.*.supportedFeatures&sort=alpha_asc&query=nix.buildMachines) or through general [Nix configuration](https://nix.dev/manual/nix/latest/advanced-topics/distributed-builds).
 
 If you run the tests on a **macOS** machine, you also need a "remote" builder for Linux; possibly a VM. [nix-darwin](https://daiderd.com/nix-darwin/) users may enable [`nix.linux-builder.enable`](https://daiderd.com/nix-darwin/manual/index.html#opt-nix.linux-builder.enable) to launch such a VM.
diff --git a/nixos/doc/manual/development/writing-modules.chapter.md b/nixos/doc/manual/development/writing-modules.chapter.md
index 67a5cc23a6aa..a86fe59e06cd 100644
--- a/nixos/doc/manual/development/writing-modules.chapter.md
+++ b/nixos/doc/manual/development/writing-modules.chapter.md
@@ -61,7 +61,7 @@ The meaning of each part is as follows.
 
 -   The first line makes the current Nix expression a function. The variable
     `pkgs` contains Nixpkgs (by default, it takes the `nixpkgs` entry of
-    `NIX_PATH`, see the [Nix manual](https://nixos.org/manual/nix/stable/#sec-common-env)
+    `NIX_PATH`, see the [Nix manual](https://nix.dev/manual/nix/latest/#sec-common-env)
     for further details), while `config` contains the full system
     configuration. This line can be omitted if there is no reference to
     `pkgs` and `config` inside the module.
diff --git a/nixos/doc/manual/installation/changing-config.chapter.md b/nixos/doc/manual/installation/changing-config.chapter.md
index 07a0074d17e7..18f31ed3f289 100644
--- a/nixos/doc/manual/installation/changing-config.chapter.md
+++ b/nixos/doc/manual/installation/changing-config.chapter.md
@@ -61,7 +61,7 @@ A repl, or read-eval-print loop, is also available. You can inspect your configu
 # nixos-rebuild repl
 ```
 
-Your configuration is loaded into the `config` variable. Use tab for autocompletion, use the `:r` command to reload the configuration files. See `:?` or [`nix repl` in the Nix manual](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-repl.html) to learn more.
+Your configuration is loaded into the `config` variable. Use tab for autocompletion, use the `:r` command to reload the configuration files. See `:?` or [`nix repl` in the Nix manual](https://nix.dev/manual/nix/latest/command-ref/new-cli/nix3-repl.html) to learn more.
 
 Finally, you can do
 
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index e729fdcbb139..b05233fdd719 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -10,11 +10,11 @@ In addition to numerous new and upgraded packages, this release has the followin
   for Flakes, but also marks the `nix` command as experimental which now has to
   be enabled via the configuration explicitly. For more information and
   instructions for upgrades, see the
-  release notes for [nix-2.4](https://nixos.org/manual/nix/stable/release-notes/rl-2.4.html),
-  [nix-2.5](https://nixos.org/manual/nix/stable/release-notes/rl-2.5.html),
-  [nix-2.6](https://nixos.org/manual/nix/stable/release-notes/rl-2.6.html),
-  [nix-2.7](https://nixos.org/manual/nix/stable/release-notes/rl-2.7.html) and
-  [nix-2.8](https://nixos.org/manual/nix/stable/release-notes/rl-2.8.html)
+  release notes for [nix-2.4](https://nix.dev/manual/nix/latest/release-notes/rl-2.4.html),
+  [nix-2.5](https://nix.dev/manual/nix/latest/release-notes/rl-2.5.html),
+  [nix-2.6](https://nix.dev/manual/nix/latest/release-notes/rl-2.6.html),
+  [nix-2.7](https://nix.dev/manual/nix/latest/release-notes/rl-2.7.html) and
+  [nix-2.8](https://nix.dev/manual/nix/latest/release-notes/rl-2.8.html)
 
 - The `firefox` browser on `x86_64-linux` now makes use of profile-guided
   optimisation, resulting in a much more responsive browsing experience.
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 4630b0987436..0e67d0264851 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -66,7 +66,7 @@ In addition to numerous new and upgraded packages, this release includes the fol
 
 ## Notable version updates {#sec-release-22.11-version-updates}
 
-- Nix has been upgraded from v2.8.1 to v2.11.0. For more information, please see the release notes for [2.9](https://nixos.org/manual/nix/stable/release-notes/rl-2.9.html), [2.10](https://nixos.org/manual/nix/stable/release-notes/rl-2.10.html) and [2.11](https://nixos.org/manual/nix/stable/release-notes/rl-2.11.html).
+- Nix has been upgraded from v2.8.1 to v2.11.0. For more information, please see the release notes for [2.9](https://nix.dev/manual/nix/latest/release-notes/rl-2.9.html), [2.10](https://nix.dev/manual/nix/latest/release-notes/rl-2.10.html) and [2.11](https://nix.dev/manual/nix/latest/release-notes/rl-2.11.html).
 
 - OpenSSL now defaults to OpenSSL 3, updated from 1.1.1.
 
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index f5d1d3016a78..8cae1b3bc1b5 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -12,7 +12,7 @@ To upgrade to the latest release, follow the [upgrade chapter](https://nixos.org
 
 In addition to numerous new and updated packages, this release has the following highlights:
 
-- The default [Nix](https://github.com/NixOS/nix) version was updated from 2.11 to 2.13. In particular, this includes a [small language alteration](https://github.com/NixOS/nix/issues/8259) in the way floats are represented in `builtins.toJSON`. See the release notes for [2.12](https://nixos.org/manual/nix/stable/release-notes/rl-2.12.html) and [2.13](https://nixos.org/manual/nix/unstable/release-notes/rl-2.13.html) for more information.
+- The default [Nix](https://github.com/NixOS/nix) version was updated from 2.11 to 2.13. In particular, this includes a [small language alteration](https://github.com/NixOS/nix/issues/8259) in the way floats are represented in `builtins.toJSON`. See the release notes for [2.12](https://nix.dev/manual/nix/latest/release-notes/rl-2.12.html) and [2.13](https://nixos.org/manual/nix/unstable/release-notes/rl-2.13.html) for more information.
 
 - The default [Linux Kernel](https://kernel.org/) was updated from version 5.15 to 6.1, see [Kernelnewbies](https://kernelnewbies.org/Linux_6.1) for what has changed. All Kernels currently shown on [kernel.org](https://kernel.org/) are available.
 
diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 0fd5f802d249..36e76cbb18d6 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -753,7 +753,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   the lazier behavior, consider using
   [`lib.lists.foldl`](https://nixos.org/manual/nixpkgs/stable#function-library-lib.lists.foldl)
   or
-  [`builtins.foldl'`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-foldl')
+  [`builtins.foldl'`](https://nix.dev/manual/nix/latest/language/builtins.html#builtins-foldl')
   instead.
 
 -  Now `magma` defaults to `magma-hip` instead of `magma-cuda`. It also
@@ -1336,7 +1336,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   the lazier behavior, consider using
   [`lib.lists.foldl`](https://nixos.org/manual/nixpkgs/stable#function-library-lib.lists.foldl)
   or
-  [`builtins.foldl'`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-foldl')
+  [`builtins.foldl'`](https://nix.dev/manual/nix/latest/language/builtins.html#builtins-foldl')
   instead.
 - [`lib.attrsets.foldlAttrs`](https://nixos.org/manual/nixpkgs/stable#function-library-lib.attrsets.foldlAttrs)
   now always evaluates the initial accumulator argument first.
diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 3bb993ec33c6..68a4e67b5eea 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -801,7 +801,7 @@ New functions:
 - [`lib.trivial.xor`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.trivial.xor): Boolean "exclusive or"
 - [`lib.lists.ifilter0`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.lists.ifilter0): Filter a list for elements that satisfy a predicate function. The predicate function is called with both the index and value for each element.
 - [`lib.lists.sortOn`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.lists.sortOn): Sort a list based on the default comparison of a derived property.
-- [`lib.path.hasStorePathPrefix`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.path.hasStorePathPrefix): Whether a [path](https://nixos.org/manual/nix/stable/language/values.html#type-path) has a [store path](https://nixos.org/manual/nix/stable/store/store-path.html#store-path) as a prefix.
+- [`lib.path.hasStorePathPrefix`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.path.hasStorePathPrefix): Whether a [path](https://nix.dev/manual/nix/latest/language/values.html#type-path) has a [store path](https://nix.dev/manual/nix/latest/store/store-path.html#store-path) as a prefix.
 - [`lib.filesystem.packagesFromDirectoryRecursive`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.filesystem.packagesFromDirectoryRecursive): Transform a directory tree containing package files suitable for `callPackage` into a matching nested attribute set of derivations.
 - [`lib.fileset.toList`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.fileset.toList): The list of file paths contained in a given file set.
 - [`lib.fileset.maybeMissing`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.fileset.maybeMissing): Create a file set from a path that may or may not exist.
diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index 9505c60d4f63..c1c23d704211 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -356,7 +356,7 @@ in
         '';
         description = ''
           Configuration for Nix, see
-          <https://nixos.org/manual/nix/stable/command-ref/conf-file.html> or
+          <https://nix.dev/manual/nix/latest/command-ref/conf-file.html> or
           {manpage}`nix.conf(5)` for available options.
           The value declared here will be translated directly to the key-value pairs Nix expects.
 
diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
index 9caca5d74079..0782c3738480 100644
--- a/nixos/modules/services/misc/nix-gc.nix
+++ b/nixos/modules/services/misc/nix-gc.nix
@@ -64,7 +64,7 @@ in
         example = "--max-freed $((64 * 1024**3))";
         type = lib.types.singleLineStr;
         description = ''
-          Options given to [`nix-collect-garbage`](https://nixos.org/manual/nix/stable/command-ref/nix-collect-garbage) when the garbage collector is run automatically.
+          Options given to [`nix-collect-garbage`](https://nix.dev/manual/nix/latest/command-ref/nix-collect-garbage) when the garbage collector is run automatically.
         '';
       };
 
diff --git a/pkgs/README.md b/pkgs/README.md
index 76c5766d6c39..07032302b32d 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -95,7 +95,7 @@ Now that this is out of the way. To add a package to Nixpkgs:
 
    - All other [`meta`](https://nixos.org/manual/nixpkgs/stable/#chap-meta) attributes are optional, but it’s still a good idea to provide at least the `description`, `homepage` and [`license`](https://nixos.org/manual/nixpkgs/stable/#sec-meta-license).
 
-   - The exact syntax and semantics of the Nix expression language, including the built-in functions, are [Nix language reference](https://nixos.org/manual/nix/stable/language/).
+   - The exact syntax and semantics of the Nix expression language, including the built-in functions, are [Nix language reference](https://nix.dev/manual/nix/latest/language/).
 
 5. To test whether the package builds, run the following command from the root of the nixpkgs source tree:
 
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 3068ad726658..6906ab098f87 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -155,7 +155,7 @@ let
 # * https://nixos.org/nixpkgs/manual/#sec-using-stdenv
 #   Details on how to use this mkDerivation function
 #
-# * https://nixos.org/manual/nix/stable/expressions/derivations.html#derivations
+# * https://nix.dev/manual/nix/latest/expressions/derivations.html#derivations
 #   Explanation about derivations in general
 {
 
@@ -509,10 +509,10 @@ mkDerivationSimple = overrideAttrs:
 # * https://nixos.org/nixpkgs/manual/#sec-using-stdenv
 #   Details on how to use this mkDerivation function
 #
-# * https://nixos.org/manual/nix/stable/expressions/derivations.html#derivations
+# * https://nix.dev/manual/nix/latest/expressions/derivations.html#derivations
 #   Explanation about derivations in general
 #
-# * [package attributes]: https://nixos.org/manual/nix/stable/glossary#package-attribute-set
+# * [package attributes]: https://nix.dev/manual/nix/latest/glossary#package-attribute-set
 {
 
 # Configure Phase
diff --git a/pkgs/test/auto-patchelf-hook/package.nix b/pkgs/test/auto-patchelf-hook/package.nix
index be03ee68c039..d6fb84825597 100644
--- a/pkgs/test/auto-patchelf-hook/package.nix
+++ b/pkgs/test/auto-patchelf-hook/package.nix
@@ -11,7 +11,7 @@
 , curl
 # This test checks that the behavior of autoPatchelfHook is correct whether
 # __structuredAttrs
-# (https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-structuredAttrs)
+# (https://nix.dev/manual/nix/latest/language/advanced-attributes#adv-attr-structuredAttrs)
 # is set or not. Hence __structuredAttrs is provided as a parameter.
 , __structuredAttrs
 }:
diff --git a/pkgs/test/check-by-name/README.md b/pkgs/test/check-by-name/README.md
index 140f5951ca33..4415d142a93d 100644
--- a/pkgs/test/check-by-name/README.md
+++ b/pkgs/test/check-by-name/README.md
@@ -27,5 +27,5 @@ Why not just build the tooling right from the PRs Nixpkgs version?
 - Because it allows CI to check all PRs, even if they would break the CI tooling.
 - Because it makes the CI check very fast, since no Nix builds need to be done, even for mass rebuilds.
 - Because it improves security, since we don't have to build potentially untrusted code from PRs.
-  The tool only needs a very minimal Nix evaluation at runtime, which can work with [readonly-mode](https://nixos.org/manual/nix/stable/command-ref/opt-common.html#opt-readonly-mode) and [restrict-eval](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-restrict-eval).
+  The tool only needs a very minimal Nix evaluation at runtime, which can work with [readonly-mode](https://nix.dev/manual/nix/latest/command-ref/opt-common.html#opt-readonly-mode) and [restrict-eval](https://nix.dev/manual/nix/latest/command-ref/conf-file.html#conf-restrict-eval).
 
