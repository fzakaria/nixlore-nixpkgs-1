From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/languages-frameworks/bazel: init
Date: Sun, 08 Dec 2024 23:16:32 +0000
Message-ID: <363400.patch.eda57c065149@nixpkgs.nixlore.dev>
In-Reply-To: <363400@nixpkgs.nixlore.dev>
References: <363400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363400/commits/eda57c0651493658134cc3c6128e90d71d57df42
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/bazel.section.md | 45 +++++++++++++++++++++++
 doc/languages-frameworks/index.md         |  1 +
 2 files changed, 46 insertions(+)
 create mode 100644 doc/languages-frameworks/bazel.section.md

diff --git a/doc/languages-frameworks/bazel.section.md b/doc/languages-frameworks/bazel.section.md
new file mode 100644
index 000000000000..e807b3516093
--- /dev/null
+++ b/doc/languages-frameworks/bazel.section.md
@@ -0,0 +1,45 @@
+# Bazel {#bazel}
+
+[Bazel](https://bazel.build/) is a build system emphasizing speed, support for multiple languages, and extensibility.
+
+It is typically used by packages that use multiple languages.
+
+## `buildBazelPackage` {#buildBazelPackage}
+
+`buildBazelPackage` is a builder used for building Bazel packages.
+
+### Parameters {#buildBazelPackage-parameters}
+
+`bazel`
+:    The package containing the version of Bazel you want to use (for example, `bazel_6`). **Required**.
+`bazelFlags`
+:    A list of flags to pass to all invocations of Bazel in the builder ([flags reference]).
+`bazelBuildFlags`
+:    A list of flags to pass to the invocation of Bazel when running `bazel build` ([flags reference]).
+bazelTestFlags
+:    A list of flags to pass to the invocation of Bazel when running `bazel test` ([flags reference]).
+bazelRunFlags
+:    A list of flags to pass to the invocation of Bazel when running `bazel run` ([flags reference]).
+runTargetFlags
+:    A list of flags to pass to the executable when running `bazel run` ([flags reference]).
+bazelFetchFlags
+:    A list of flags to pass to the executable when running `bazel fetch` when downloading dependencies ([flags reference]).
+bazelTargets
+:    A list of [target]s to pass to all invocations of Bazel in the builder.
+bazelTestTargets
+:    A list of [target]s to pass to the invocation of Bazel when running `bazel test`.
+bazelRunTarget
+:    The [target] to pass to the invocation of Bazel when running `bazel run`.
+buildAttrs
+:    An attribute set containing values that will be passed to `stdenv.mkDerivation` inside `buildBazelPackage`.
+fetchAttrs
+:    An attribute set containing values that will be passed to the fixed-output derivation's `stdenv.mkDerivation` inside `buildBazelPackage`. **`hash` is required.**
+removeRulesCC
+:    When set to `false`, the built-in `rules_cc` is preserved, which is often needed in some older packages. Bazel is attempting to move these rules to [a separate repository](https://github.com/bazelbuild/rules_cc).
+removeLocalConfigCc
+:    When set to `false`, the built-in `local_config_cc` is preserved, which is often needed in some older packages.
+removeLocal
+:    When set to `false`, all built-in rules starting with `local_` are preserved.
+
+[flags reference]: https://bazel.build/docs/user-manual
+[target]: https://bazel.build/concepts/build-ref#targets
diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
index a8a13ce5b9e2..e0677cf43093 100644
--- a/doc/languages-frameworks/index.md
+++ b/doc/languages-frameworks/index.md
@@ -53,6 +53,7 @@ Each supported language or software ecosystem has its own package set named `<la
 ```{=include=} sections
 agda.section.md
 android.section.md
+bazel.section.md
 beam.section.md
 bower.section.md
 chicken.section.md
