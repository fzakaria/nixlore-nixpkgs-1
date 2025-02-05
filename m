From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc/rl-2611: mention buildPythonPackages prioritising installCheck arguments
Date: Wed, 05 Feb 2025 15:17:26 +0000
Message-ID: <379637.patch.617a47967da3@nixpkgs.nixlore.dev>
In-Reply-To: <379637@nixpkgs.nixlore.dev>
References: <379637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379637/commits/617a47967da3bcf65fd27fe70895d6c0762916dd
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 57e443dfd8dc..da13e1396287 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -40,6 +40,28 @@
 
 - `databricks-cli` has been updated from `0.290.2` to `1.x.x`, the first major release. OAuth tokens for interactive logins (`auth_type = databricks-cli`) are now stored in the OS-native secure store by default (Secret Service on Linux) instead of `~/.databricks/token-cache.json`; cached tokens from older versions are not migrated, so run `databricks auth login` once per profile after upgrading. To keep the previous file-backed storage, set `DATABRICKS_AUTH_STORAGE=plaintext` or add `auth_storage = plaintext` under `[__settings__]` in `~/.databrickscfg`. Additionally, the `vector_search_endpoints` DABs resource renamed `min_qps` to `target_qps` (and the `vector-search-endpoints` command renamed `--min-qps` to `--target-qps`). See the [upstream changelog](https://github.com/databricks/cli/blob/main/CHANGELOG.md) for details.
 
+- `python3Packages.buildPythonPackage` and `python3Packages.buildPythonApplication` are moving toward direct specification of `installCheck` attributes, away from the historical check-to-installCheck mapping.
+  This enforces the attribute correctness of `finalAttrs`.
+
+  We provide best-effort compatibility that doesn't contradict with the goal of attribute correctness, but the compatibility behaviours would be removed in future releases.
+  The compatibility layer currently does the following:
+  - Append all `check` arguments to the `installCheck` argumenst when passing the `installCheck` attributes, with the exception for `doCheck` and `checkPhase`.
+  - Run `preCheckHooks` after `preInstallCheck` (and `preInstallCheckHooks`); the same applies to `postCheckHooks`.
+  - When `checkPhase` is specified instead of `installCheckPhase`, replace its `runHook preCheck` and `runHook postCheck` with proper `installCheck` values and pass as `installCheckPhase`.
+
+    When both `installCheckPhase` and `checkPhase` is specified, warn and take only `installCheckPhase`.
+
+  Other backward incompatibility worth noticing:
+  - Hooks aiming to provide defalut installCheckPhase commands for `buildPythonPackage`/`buildPythonApplication` -constructed packages
+    should now provide themself as a default value of `installCheckHook`,
+    and should `runHook preInstallCheck` instead of `runHook preCheck`.
+    The in-tree test hooks `pytestCheckHook` and `unittestCheckHook` has been converted as stated.
+  - As test commands in `pytestCheckHook` and `unittestCheckHook` now runs as `installCheckPhase` instead of one of the `preDistPhases`.
+  This shifts their execution forward.
+
+  Package and hook authors should make sure not to pollute the environment for later-executed commands.
+  For example, [arbitrary locale changes break Sphinx document generation](https://github.com/NixOS/nixpkgs/pull/383766), as `sphinxHook` is now executed after `pytestCheckHook`.
+
 - `hurl` has been updated to `8.x.x` which has some breaking changes. See [upstream changelog](https://github.com/Orange-OpenSource/hurl/releases/tag/8.0.0) for details.
 
 - The existing `wasm32-wasi` target has become `wasm32-wasip1` and `pkgsCross.wasi32` has become `pkgsCross.wasm32-wasip1`, aligning with LLVM's nomenclature. Aliases are in place and old forms will continue to be parsed but there might be some breakage if you're relying on the exact form of these (e.g., in sysroot paths).
