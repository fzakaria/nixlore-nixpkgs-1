From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs: Allow passing {host,build}Platform directly instead of *[sS]ystem
Date: Thu, 04 Jul 2024 16:50:43 +0000
Message-ID: <324614.patch.96898b50f72b@nixpkgs.nixlore.dev>
In-Reply-To: <324614@nixpkgs.nixlore.dev>
References: <324614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324614/commits/96898b50f72b7ae17c08300e42a68c67b58a5a5d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new interface has already been applied successfully in NixOS, with its
`nixpkgs.hostPlatform` and `nixpkgs.buildPlatform` options.
It has removed the need to specify the platform or its system string in
`nixosSystem` calls for `nixos-generate-config` users.
More generally, it adopting these cross compilation terms directly simplifies
the overall design, even if that's not quite reflected in the implementation
yet.

To illustrate, the `hostPlatform` option is always defined and reliably
produces the host platform for users who don't use the legacy options.
This is in contrast to `nixpkgs.crossSystem`, which is usually not
even defined, and `nixpkgs.localSystem` which is usually the wrong
platform to refer to in a config file.

Ideally we'd clean up the `nixpkgs.{system,localSystem,crossSystem}`
options to reduce complexity and confusion. But the interface in
Nixpkgs was still based on the old terminology and behavior.
By introducing these parameters also in Nixpkgs, the users experience
from NixOS carries over to Nixpkgs.

Further simplifications in the code base are now possible, specifically

- stage.nix and related files still work with {local,cross}System,
  and have logic like

      ${if stdenv.hostPlatform == stdenv.buildPlatform
        then "localSystem" else "crossSystem"} = <...>

  ... which is really just

      hostPlatform = <...>

  This can now be simplified by refactoring this code to work with
  {host,build}Platform variables instead.

- NixOS can forward its platform options directly to its Nixpkgs call.
  This pays off when the `*[sS]ystem` options are removed.

[without much trouble]: https://github.com/NixOS/nixpkgs/pull/237218
---
 doc/nav.json                       |   4 +
 doc/redirects.json                 |  33 ++++
 doc/using/as-a-function.chapter.md | 186 +++++++++++++++++++++++
 pkgs/test/top-level/default.nix    | 236 +++++++++++++++++++++++++++++
 pkgs/top-level/default.nix         |  80 ++++++++--
 pkgs/top-level/impure.nix          |  42 ++++-
 6 files changed, 571 insertions(+), 10 deletions(-)
 create mode 100644 doc/using/as-a-function.chapter.md

diff --git a/doc/nav.json b/doc/nav.json
index fcd077f8abf5..d175e63a1b3f 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -39,6 +39,10 @@
           "id": "platform-support",
           "file": "using/platform-support.chapter.md"
         },
+        {
+          "id": "as-a-function",
+          "file": "using/as-a-function.chapter.md"
+        },
         {
           "id": "configuration",
           "file": "using/configuration.chapter.md"
diff --git a/doc/redirects.json b/doc/redirects.json
index 32c14fced5e0..ecdccc7c7588 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -123,6 +123,12 @@
   "ex-modularServiceCompliance-nixos": [
     "index.html#ex-modularServiceCompliance-nixos"
   ],
+  "ex-nixpkgs-pure-cross": [
+    "index.html#ex-nixpkgs-pure-cross"
+  ],
+  "ex-nixpkgs-pure-native": [
+    "index.html#ex-nixpkgs-pure-native"
+  ],
   "ex-pkgs-replace-vars": [
     "index.html#ex-pkgs-replace-vars",
     "index.html#ex-pkgs-substituteAll",
@@ -506,6 +512,33 @@
   "chap-overlays": [
     "index.html#chap-overlays"
   ],
+  "sec-nixpkgs-arguments": [
+    "index.html#sec-nixpkgs-arguments"
+  ],
+  "sec-nixpkgs-arguments-config": [
+    "index.html#sec-nixpkgs-arguments-config"
+  ],
+  "sec-nixpkgs-arguments-cross": [
+    "index.html#sec-nixpkgs-arguments-cross"
+  ],
+  "sec-nixpkgs-arguments-crossOverlays": [
+    "index.html#sec-nixpkgs-arguments-crossOverlays"
+  ],
+  "sec-nixpkgs-arguments-native": [
+    "index.html#sec-nixpkgs-arguments-native"
+  ],
+  "sec-nixpkgs-arguments-overlays": [
+    "index.html#sec-nixpkgs-arguments-overlays"
+  ],
+  "sec-nixpkgs-arguments-platforms": [
+    "index.html#sec-nixpkgs-arguments-platforms"
+  ],
+  "sec-nixpkgs-arguments-systems-legacy": [
+    "index.html#sec-nixpkgs-arguments-systems-legacy"
+  ],
+  "sec-nixpkgs-function": [
+    "index.html#sec-nixpkgs-function"
+  ],
   "sec-nixpkgs-release-26.11": [
     "release-notes.html#sec-nixpkgs-release-26.11"
   ],
diff --git a/doc/using/as-a-function.chapter.md b/doc/using/as-a-function.chapter.md
new file mode 100644
index 000000000000..14c3763efdfd
--- /dev/null
+++ b/doc/using/as-a-function.chapter.md
@@ -0,0 +1,186 @@
+# Nixpkgs as a Function {#sec-nixpkgs-function}
+
+Depending on how you use Nixpkgs, you may interact with it as a [Nix function].
+Its arguments are configuration, like the chosen host platform, and its output is the configured Nixpkgs package set, usually referred to as `pkgs` in code.
+`pkgs` contains many packages, but also package sets, functions and a `_type = "pkgs";` marker.
+
+Often the function call to configure Nixpkgs is made for you.
+Consider a setup with [Nix channels], the Nixpkgs files are located by [`<nixpkgs>`][Nix lookup path]. 
+
+```console
+$ nix repl -f '<nixpkgs>'
+Added 28788 variables.
+...
+```
+
+<!-- -f: abbreviated form because it is very frequently used -->
+Here [`nix repl`] [`-f`][`nix repl -f`] automatically imported the Nixpkgs function and invoked it for you, bringing all attributes of `pkgs` into the REPL's scope.
+
+Most Nix commands accept [`--arg`] and [`--argstr`] options to pass arguments to the Nixpkgs function.
+
+In an expression, you can use the `import <nixpkgs> { }` syntax to [import](https://nix.dev/manual/nix/latest/language/builtins.html#builtins-import) the Nixpkgs function, and immmediately [apply] it.
+
+```nix
+let
+  pkgs = import <nixpkgs> {
+    config = {
+      allowUnfree = true;
+    };
+  };
+in
+pkgs.hello
+```
+
+> [!NOTE]
+>
+> These examples so far have relied implicitly on the [impure] [`builtins.currentSystem`] variable to configure the package set to be able to run on your system.
+>
+> If you want to be sure to avoid `builtins.currentSystem` while configuring Nixpkgs, and you want to ignore configuration in `~/.config/nixpkgs` and environment variables, invoke `<nixpkgs/pkgs/top-level>` instead.
+
+To make sure you can reproduce your evaluations, you may use [pinning] or a lock file, such as provided by [`npins`] or [Flakes].
+
+## Arguments {#sec-nixpkgs-arguments}
+
+For historical reasons, the platform and cross compilation parameters can be specified in multiple ways.
+
+If you run Nix in pure mode, or if you work with expressions for multiple host platforms, use `hostPlatform` for native compilation (locally or on a remote machine), and both `hostPlatform` and `buildPlatform` for cross compilation.
+
+### `hostPlatform` and `buildPlatform` {#sec-nixpkgs-arguments-platforms}
+
+- `hostPlatform` is the platform for which the package set is built.
+  This means that the binaries in the outputs are compatible with `hostPlatform`.
+
+  You may specify this as a cpu-os string, such as `"x86_64-linux"`, or `aarch64-darwin`, or you can pass a more detailed platform object as produced with `lib.systems`. <!-- FIXME: link to lib.systems docs, which are missing?? -->
+
+- `buildPlatform` (default: value of `hostPlatform`) is the platform on which the derivation's [`builder`](https://nix.dev/manual/nix/latest/store/derivation/#builder) process will run.
+
+  If you are not cross-compiling, the default value is all you need.
+
+  Nix checks that its builds run on the right type of machine, and it can [dispatch builds to configured hosts](https://nix.dev/manual/nix/latest/advanced-topics/distributed-builds.html) so that "building on" is transparent to users once declared. It does so using the derivation [`system` attribute], whose value comes from `buildPlatform`.
+
+  Values are specified in the same formats as `hostPlatform`.
+
+#### Use case: native compilation {#sec-nixpkgs-arguments-native}
+
+This shows how to explicitly request packages that are built for a specific platform, not relying on [`builtins.currentSystem`].
+The packages will be built natively, which is to say that the host and build platform are the same.
+
+If you request to build this on a host that is not compatible, you need a [remote builder].
+
+::: {.example #ex-nixpkgs-pure-native}
+
+# Natively compiled package
+
+```nix
+let
+  pkgs = imports <nixpkgs> {
+    hostPlatform = "x86_64-linux";
+  };
+in
+pkgs.hello
+```
+
+:::
+
+#### Use case: cross compiling {#sec-nixpkgs-arguments-cross}
+
+This expression will produce packages that are built on `x86_64-linux` machines, but whose outputs can run on `riscv64-linux`.
+
+The expression is pure, so it will produce the same outcome even when invoked from a `aarch64-darwin` machine.
+For that to work, the macOS machine needs the packages to be available in a cache or it needs a [remote builder] that can build `x86_64-linux` derivations.
+
+If you were to use [`builtins.currentSystem`] for `buildPlatform`, you would instantiate different derivations depending where you invoked the evaluation.
+This results in different store paths.
+
+> [!NOTE]
+>
+> This is expected, because building on a different platform is a materially different process that can not be brushed off as a mere [build impurity].
+> Under (the default) [input addressing], this means that the derivation output store paths are always different, due to [`system`](https://nix.dev/manual/nix/latest/store/derivation/index.html#system) being included.
+> Under [content addressing] ([experimental](https://nix.dev/manual/nix/latest/development/experimental-features#xp-feature-ca-derivations)), the derivation output store paths may coincide, making `buildPlatform`-invariance testable, and reducing storage needs. While content addressed build outputs do reduce the build load in general, it does not remove the requirement to actually build on the `buildPlatform`, as success on one platform need not imply success on another, and Nix is designed so that you can reproduce a build *as specified*.
+
+In practice, when you are in a team that uses multiple CPU architectures or operating systems to deploy *from*, you will notice that equivalent deployments have different store paths, resulting in unnecessary rebuilds, more store path copying, and unnecessary updates to equivalent configurations with different `buildPlatform`s.
+For these reason, it is recommended to use pure configurations where the platform parameters are set to fixed values.
+
+::: {.example #ex-nixpkgs-pure-cross}
+
+# Cross-compiled package
+
+```nix
+let
+  pkgs = imports <nixpkgs> {
+    hostPlatform = "riscv64-linux";
+    buildPlatform = "x86_64-linux";
+  };
+in
+pkgs.hello
+```
+
+:::
+
+### Legacy arguments `system`, `localSystem` and `crossSystem` {#sec-nixpkgs-arguments-systems-legacy}
+
+`crossSystem` and `system` (or `localSystem`) are ok to use on the command line, but are not recommended for pure Nix code (such as Nix flakes), or Nix code that manages the invocation of the Nixpkgs function.
+These parameters existed before [`hostPlatform` and `buildPlatform`](#sec-nixpkgs-arguments-platforms) were introduced.
+They are still supported, but are not recommended for new code.
+
+The main difference is that these parameters default to [`builtins.currentSystem`], which does not work for pure code.
+
+Furthermore, their design is optimized for impure command line use.
+
+The term "local" is misleading, because it need not match the platform where the Nix command is run.
+
+The term "cross" is also misleading because its value may equal `localSystem`.
+
+Finally `crossSystem` may have to be unset as an input, complicating some code that calls the Nixpkgs function.
+<!-- This example transgresses the guidelines a bit, but we have an audience here that needs answers, because who likes change. Without explanation, this comes across as a superficial, unnecessary and annoying change. Remove this example in 2026 when it is irrelevant. -->
+For example, [`nixos-generate-config`] wasn't initially able to set the platform in `hardware-configuration.nix` without making assumptions about cross versus native compilation, resulting in a need for you to manually specify `system` when Flakes were introduced.
+
+### `config` {#sec-nixpkgs-arguments-config}
+
+Example:
+
+```nix
+import <nixpkgs> {
+  config = {
+    allowUnfree = true;
+  };
+}
+```
+
+See [Configuration](#sec-config-options-reference) for details.
+
+### `overlays` {#sec-nixpkgs-arguments-overlays}
+
+Overlays are expressions that modify the package set.
+
+See [Overlays](#chap-overlays) for more information.
+
+### `crossOverlays` {#sec-nixpkgs-arguments-crossOverlays}
+
+<!-- Source: https://matthewbauer.us/slides/always-be-cross-compiling.pdf -->
+Cross overlays apply only to the final package set in cross compilation.
+This means that [`buildPackages`] and [`nativeBuildInputs`] are unaffected by these overlays and this increases the number of build dependencies that can be retrieved from the cache, or can be reused from a previous build.
+
+[Nix function]: https://nix.dev/manual/nix/latest/language/constructs.html#functions
+[Nix channels]: https://nix.dev/manual/nix/latest/command-ref/nix-channel.html
+[Nix lookup path]: https://nix.dev/manual/nix/latest/language/constructs/lookup-path.html
+[`builtins.currentSystem`]: https://nix.dev/manual/nix/latest/language/builtin-constants.html#builtins-currentSystem
+[`system` attribute]: https://nix.dev/manual/nix/latest/language/derivations#attr-system
+[`--arg`]: https://nix.dev/manual/nix/latest/command-ref/opt-common.html?highlight=--arg#opt-arg
+[`--argstr`]: https://nix.dev/manual/nix/latest/command-ref/opt-common.html?highlight=--argstr#opt-argstr
+[apply]: https://nix.dev/manual/nix/latest/language/operators
+[impure]: https://nix.dev/manual/nix/latest/command-ref/conf-file.html?highlight=pure-eval#conf-pure-eval
+[`npins`]: https://nix.dev/guides/recipes/dependency-management.html
+[Flakes]: https://nix.dev/concepts/flakes.html#flakes
+[pinning]: https://nix.dev/reference/pinning-nixpkgs.html
+<!-- TODO: publish NixOS man pages -->
+[`nixos-generate-config`]: https://nixos.org/manual/nixos/stable/#sec-installation
+<!-- TODO: make more specific -->
+[`buildPackages`]: #ssec-cross-dependency-implementation
+<!-- TODO: make more specific -->
+[`nativeBuildInputs`]: #ssec-stdenv-dependencies-propagated
+[`nix repl`]: https://nix.dev/manual/nix/latest/command-ref/new-cli/nix3-repl.html
+[`nix repl -f`]: https://nix.dev/manual/nix/latest/command-ref/new-cli/nix3-repl?highlight=--file#opt-file
+[remote builder]: https://nix.dev/manual/nix/latest/advanced-topics/distributed-builds.html
+[input addressing]: https://nix.dev/manual/nix/latest/store/derivation/outputs/input-address
+[build impurity]: https://nix.dev/manual/nix/latest/glossary.html#gloss-purity
diff --git a/pkgs/test/top-level/default.nix b/pkgs/test/top-level/default.nix
index cba4ad12a364..97a80f753123 100644
--- a/pkgs/test/top-level/default.nix
+++ b/pkgs/test/top-level/default.nix
@@ -1,3 +1,4 @@
+# nix-build -A tests.top-level
 { lib, pkgs, ... }:
 let
   nixpkgsFun = import ../../top-level;
@@ -129,4 +130,239 @@ lib.recurseIntoAttrs {
     in
     assert pkgs.config.allowVariants -> (all.hello == all-reversed.hello);
     pkgs.emptyFile;
+
+  invocations-pure =
+    let
+      # Compare platforms using the `lib` of the invocations under test.
+      # An elaborated platform embeds functions, such as the assertions in
+      # `parsed.abi`, and a function value is only ever equal to itself, so
+      # `systems.equals` holds only when both sides were elaborated by the same
+      # `lib`. The ambient `pkgs.lib` is not always that one: Nixpkgs CI
+      # evaluates with `__allowFileset = false`, which makes it an `extend`-ed
+      # instance.
+      lib = native-s.lib;
+
+      inherit (lib.systems) elaborate;
+      assertEqualPkgPlatforms =
+        a: b:
+        # NOTE: equals should become obsolete, but currently isn't when comparing
+        #       between two distinct Nixpkgs invocations
+        #       `equals` should not be used in most places because it is a bit slow.
+        assert lib.systems.equals a.stdenv.hostPlatform b.stdenv.hostPlatform;
+        assert lib.systems.equals a.stdenv.buildPlatform b.stdenv.buildPlatform;
+        assert lib.systems.equals a.stdenv.targetPlatform b.stdenv.targetPlatform;
+        true;
+
+      native-s = import ../../.. { system = "i686-linux"; };
+      native-ls = import ../../.. { localSystem.system = "i686-linux"; };
+      native-le = import ../../.. { localSystem = lib.systems.elaborate "i686-linux"; };
+      native-h = import ../../.. { hostPlatform = "i686-linux"; };
+      native-he = import ../../.. { hostPlatform = lib.systems.elaborate "i686-linux"; };
+
+      cross-1-s-cs = import ../../.. {
+        system = "i686-linux";
+        crossSystem = "armv7l-linux";
+      };
+      cross-1-s-css = import ../../.. {
+        system = "i686-linux";
+        crossSystem.system = "armv7l-linux";
+      };
+      cross-1-s-cse = import ../../.. {
+        system = "i686-linux";
+        crossSystem = elaborate "armv7l-linux";
+      };
+      cross-1-ls-cs = import ../../.. {
+        localSystem.system = "i686-linux";
+        crossSystem = "armv7l-linux";
+      };
+      cross-1-ls-css = import ../../.. {
+        localSystem.system = "i686-linux";
+        crossSystem.system = "armv7l-linux";
+      };
+      cross-1-ls-cse = import ../../.. {
+        localSystem.system = "i686-linux";
+        crossSystem = elaborate "armv7l-linux";
+      };
+      cross-1-le-cs = import ../../.. {
+        localSystem = elaborate "i686-linux";
+        crossSystem = "armv7l-linux";
+      };
+      cross-1-le-css = import ../../.. {
+        localSystem = elaborate "i686-linux";
+        crossSystem.system = "armv7l-linux";
+      };
+      cross-1-le-cse = import ../../.. {
+        localSystem = elaborate "i686-linux";
+        crossSystem = elaborate "armv7l-linux";
+      };
+      cross-1-b-h = import ../../.. {
+        buildPlatform = "i686-linux";
+        hostPlatform = "armv7l-linux";
+      };
+      cross-1-b-hs = import ../../.. {
+        buildPlatform = "i686-linux";
+        hostPlatform.system = "armv7l-linux";
+      };
+      cross-1-b-he = import ../../.. {
+        buildPlatform = "i686-linux";
+        hostPlatform = elaborate "armv7l-linux";
+      };
+      cross-1-bs-h = import ../../.. {
+        buildPlatform.system = "i686-linux";
+        hostPlatform = "armv7l-linux";
+      };
+      cross-1-bs-hs = import ../../.. {
+        buildPlatform.system = "i686-linux";
+        hostPlatform.system = "armv7l-linux";
+      };
+      cross-1-bs-he = import ../../.. {
+        buildPlatform.system = "i686-linux";
+        hostPlatform = elaborate "armv7l-linux";
+      };
+      cross-1-be-h = import ../../.. {
+        buildPlatform = elaborate "i686-linux";
+        hostPlatform = "armv7l-linux";
+      };
+      cross-1-be-hs = import ../../.. {
+        buildPlatform = elaborate "i686-linux";
+        hostPlatform.system = "armv7l-linux";
+      };
+      cross-1-be-he = import ../../.. {
+        buildPlatform = elaborate "i686-linux";
+        hostPlatform = elaborate "armv7l-linux";
+      };
+
+    in
+
+    # NATIVE
+    # ------
+
+    assert lib.systems.equals native-s.stdenv.hostPlatform (elaborate "i686-linux");
+    assert lib.systems.equals native-s.stdenv.buildPlatform (elaborate "i686-linux");
+
+    # sample reflexivity (sanity check)
+    assert assertEqualPkgPlatforms native-s native-s;
+    # check the rest (assume transitivity to avoid n^2 checks)
+    assert assertEqualPkgPlatforms native-s native-ls;
+    assert assertEqualPkgPlatforms native-s native-le;
+    assert assertEqualPkgPlatforms native-s native-h;
+    assert assertEqualPkgPlatforms native-s native-he;
+
+    # These pairs must be identical
+    assert native-s.stdenv.hostPlatform == native-s.stdenv.buildPlatform;
+    assert native-ls.stdenv.hostPlatform == native-ls.stdenv.buildPlatform;
+    assert native-le.stdenv.hostPlatform == native-le.stdenv.buildPlatform;
+    assert native-h.stdenv.hostPlatform == native-h.stdenv.buildPlatform;
+    assert native-he.stdenv.hostPlatform == native-he.stdenv.buildPlatform;
+
+    # CROSS
+    # -----
+
+    assert lib.systems.equals cross-1-s-cs.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-s-cs.stdenv.buildPlatform (elaborate "i686-linux");
+
+    # sample reflexivity (sanity check)
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-s-cs;
+    # check the rest (assume transitivity to avoid n^2 checks)
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-s-css;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-s-cse;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-ls-cs;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-ls-css;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-ls-cse;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-le-cs;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-le-css;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-le-cse;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-b-h;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-b-hs;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-b-he;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-bs-h;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-bs-hs;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-bs-he;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-be-h;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-be-hs;
+    assert assertEqualPkgPlatforms cross-1-s-cs cross-1-be-he;
+
+    assert lib.systems.equals cross-1-s-cs.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-s-css.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-s-cse.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-ls-cs.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-ls-css.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-ls-cse.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-le-cs.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-le-css.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-le-cse.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-b-h.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-b-hs.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-b-he.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-bs-h.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-bs-hs.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-bs-he.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-be-h.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-be-hs.stdenv.hostPlatform (elaborate "armv7l-linux");
+    assert lib.systems.equals cross-1-be-he.stdenv.hostPlatform (elaborate "armv7l-linux");
+
+    assert lib.systems.equals cross-1-s-cs.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-s-css.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-s-cse.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-ls-cs.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-ls-css.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-ls-cse.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-le-cs.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-le-css.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-le-cse.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-b-h.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-b-hs.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-b-he.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-bs-h.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-bs-hs.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-bs-he.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-be-h.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-be-hs.stdenv.buildPlatform (elaborate "i686-linux");
+    assert lib.systems.equals cross-1-be-he.stdenv.buildPlatform (elaborate "i686-linux");
+
+    # builtins.trace ''
+    #   Tests passed, but note that the impure use cases are not included here.
+
+    #   Impurely specified native compilation,
+    #   currentSystem as build -> currentSystem as host:
+
+    #       nix-build -A hello
+
+    #   Impurely specified cross compilation for specified host,
+    #   currentSystem as build -> crossSystem as host:
+
+    #       nix-build --argstr crossSystem armv7l-linux -A hello
+
+    # ''
+
+    pkgs.emptyFile;
+
+  invocations-impure =
+    if !builtins ? currentSystem then
+      lib.trace "Skipping invocations-impure test, because we don't have currentSystem here. Don't forget to also run the top-level tests in impure mode!" pkgs.emptyFile
+    else
+      let
+        # Compare platforms using the `lib` of the invocations under test,
+        # for the reason given in `invocations-pure` above.
+        lib = impureNative.lib;
+
+        # As a mere expression, we don't get to pick currentSystem, so we have to
+        # pick a different one dynamically.
+        otherSystem = if builtins.currentSystem == "x86_64-linux" then "aarch64-linux" else "x86_64-linux";
+        otherSystemElaborated = lib.systems.elaborate otherSystem;
+        currentSystemElaborated = lib.systems.elaborate builtins.currentSystem;
+
+        impureNative = import ../../.. { };
+        impureCross = import ../../.. { crossSystem = otherSystem; };
+      in
+      # Obviously
+      assert !lib.systems.equals currentSystemElaborated otherSystemElaborated;
+
+      assert lib.systems.equals impureNative.stdenv.hostPlatform currentSystemElaborated;
+      assert lib.systems.equals impureNative.stdenv.buildPlatform currentSystemElaborated;
+
+      assert lib.systems.equals impureCross.stdenv.hostPlatform otherSystemElaborated;
+      assert lib.systems.equals impureCross.stdenv.buildPlatform currentSystemElaborated;
+
+      pkgs.emptyFile;
 }
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index c00efe313abd..273ed74d2618 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -18,13 +18,30 @@
   or dot-files.
 */
 
+let
+  # This file has pure behavior, unlike pkgs/top-level/impure.nix or default.nix,
+  # so we can't infer everything from the expression language environment.
+  noArgumentError = abort ''
+    You must specify the hostPlatform argument to nixpkgs, to specify the platform on which the packages will run.
+    Example:
+      nixpkgs { hostPlatform = "x86_64-linux"; }
+  '';
+in
 {
-  # The system packages will be built on. See the manual for the
+  # Where the packages will run
+  # See doc/using/as-a-function.chapter.md
+  hostPlatform ? noArgumentError,
+
+  # Where the derivations are built. Default: hostPlatform.
+  # See doc/using/as-a-function.chapter.md
+  buildPlatform ? hostPlatform,
+
+  # (legacy) The system packages will be built on. See the manual for the
   # subtle division of labor between these two `*System`s and the three
   # `*Platform`s.
-  localSystem,
+  localSystem ? noArgumentError,
 
-  # The system packages will ultimately be run on.
+  # (legacy) The system packages will ultimately be run on.
   crossSystem ? null,
 
   # Allow a configuration attribute set to be passed in as an argument.
@@ -76,7 +93,7 @@ let
         }
       );
 
-  inherit (lib) throwIfNot throwIf;
+  inherit (lib) intersectAttrs throwIfNot throwIf;
 
   x86_64DarwinDeprecationMessage = ''
     Nixpkgs 26.11 has dropped support for x86_64-darwin.
@@ -104,11 +121,43 @@ let
       https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.11
   '';
 
+  legacySystemArgsUsed = intersectAttrs {
+    system = null;
+    localSystem = null;
+    crossSystem = null;
+  } args;
+
+  intentToCrossCompile =
+    # is it legacy cross?
+    (args ? localSystem && !lib.systems.equals crossSystem localSystem)
+    # is it new cross?
+    || (args ? buildPlatform && args ? hostPlatform && !lib.systems.equals crossSystem localSystem);
+
   checked =
     (throwIfNot (lib.isList overlays) "The overlays argument to nixpkgs must be a list.")
       (throwIfNot (lib.all lib.isFunction overlays) "All overlays passed to nixpkgs must be functions.")
       (throwIfNot (lib.isList crossOverlays) "The crossOverlays argument to nixpkgs must be a list.")
       (throwIfNot (lib.all lib.isFunction crossOverlays) "All crossOverlays passed to nixpkgs must be functions.")
+      (throwIf (args ? buildPlatform && !args ? hostPlatform) ''
+        nixpkgs: You have only specified buildPlatform, but not hostPlatform.
+          - For cross compilation: specify both
+          - For native compilation: just specify hostPlatform; buildPlatform defaults to it
+      '')
+      (throwIf (args ? hostPlatform && (legacySystemArgsUsed != { })) ''
+        nixpkgs: You have specified hostPlatform, but also one of the system, localSystem, or crossSystem.
+        Mixing legacy system arguments and hostPlatform is not supported.
+        ${
+          if intentToCrossCompile then
+            ''
+              For cross compilation, please specify the nixpkgs arguments
+                - hostPlatform: the platform on which the packages will run
+                - buildPlatform: the platform on which the derivations are built
+            ''
+          else
+            ""
+        }
+        If you are not cross-compiling, please specify only hostPlatform.
+      '')
       (
         throwIf (
           ((localSystem.isDarwin && localSystem.isx86) || (crossSystem.isDarwin && crossSystem.isx86))
@@ -116,7 +165,11 @@ let
         ) x86_64DarwinDeprecationMessage
       );
 
-  localSystem = lib.systems.elaborate args.localSystem;
+  localSystem =
+    if args ? hostPlatform then
+      lib.systems.elaborate buildPlatform
+    else
+      lib.systems.elaborate args.localSystem;
 
   # Condition preserves sharing which in turn affects equality.
   #
@@ -131,10 +184,19 @@ let
   # Both systems are semantically equivalent as the same vendor and ABI are
   # inferred from the system double in `localSystem`.
   crossSystem =
-    let
-      system = lib.systems.elaborate crossSystem0;
-    in
-    if crossSystem0 == null || lib.systems.equals system localSystem then localSystem else system;
+    if args ? hostPlatform then
+      if
+        lib.systems.equals (lib.systems.elaborate buildPlatform) (lib.systems.elaborate hostPlatform)
+      then
+        # If equal, make them identical, so `==` works on this pair of platforms.
+        localSystem
+      else
+        (lib.systems.elaborate hostPlatform)
+    else
+      let
+        system = lib.systems.elaborate crossSystem0;
+      in
+      if crossSystem0 == null || lib.systems.equals system localSystem then localSystem else system;
 
   # Allow both:
   # { /* the config */ } and
diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index b1371e5fef8e..f30aa0c83bc2 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -10,6 +10,17 @@ let
 in
 
 {
+  # Where the packages will run
+  hostPlatform ?
+    # unreachable
+    abort
+      "argument `hostPlatform` is optional in top-level/impure.nix, but has no default, because it and related arguments are processed in top-level/default.nix instead",
+  # Where the derivations are built
+  buildPlatform ?
+    # unreachable
+    abort
+      "argument `buildPlatform` is optional in top-level/impure.nix, but has no default, because it and related arguments are processed in top-level/default.nix instead",
+
   # We put legacy `system` into `localSystem`, if `localSystem` was not passed.
   # If neither is passed, assume we are building packages on the current
   # (build, in GNU Autotools parlance) platform.
@@ -52,9 +63,38 @@ in
 assert args ? localSystem -> !(args ? system);
 assert args ? system -> !(args ? localSystem);
 
+# # Similarly for more recently soft-deprecated parameters, in which case we
+# # don't want to mix and match:
+# # Either use the pre 24.11 legacy attrs, or {host,build}Platform.
+# assert (args ? localSystem || args ? system || args ? crossSystem) != (args ? hostPlatform || args ? buildPlatform);
+let
+  # If legacy args are passed, we need to perform the localSystem default logic here.
+  # If they are not passed,
+  hasLegacyArgs = args ? system || args ? localSystem || args ? crossSystem;
+  impureArgs =
+    !args ? system
+    && !args ? localSystem
+    && !args ? crossSystem
+    && !args ? hostPlatform
+    && !args ? buildPlatform;
+in
+
 import ./. (
   removeAttrs args [ "system" ]
   // {
-    inherit config overlays localSystem;
+    inherit config overlays;
   }
+  // (
+    if hasLegacyArgs || impureArgs then
+      {
+        # default.nix is a bit simpler than impure.nix (here), as we only perform the
+        # defaulting behavior here...
+        inherit localSystem;
+      }
+    else
+      {
+        # ... however, for the new {host,build}Platform, we
+        # don't want to trigger the checks in default.nix or weaken those checks.
+      }
+  )
 )
