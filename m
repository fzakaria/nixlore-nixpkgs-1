From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zen-browser: init at 1.23.4b
Date: Tue, 10 Dec 2024 17:41:55 +0000
Message-ID: <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992/commits/2e6e6a9e85536ec6a1396046eca8a7e6e4d077ae
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: glm-5.3-flash

Co-authored-by: Matthew Penner <me@matthewp.io>
Co-authored-by: Ruby Iris Juric <ruby@srxl.me>
Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 nixos/tests/all-tests.nix                     |   4 +
 .../ze/zen-browser-unwrapped/package.nix      | 238 ++++++++++
 .../patch-surfer-git-usage.patch              | 424 ++++++++++++++++++
 .../ze/zen-browser-unwrapped/update.nix       |  99 ++++
 pkgs/by-name/ze/zen-browser/package.nix       |   4 +
 5 files changed, 769 insertions(+)
 create mode 100644 pkgs/by-name/ze/zen-browser-unwrapped/package.nix
 create mode 100644 pkgs/by-name/ze/zen-browser-unwrapped/patch-surfer-git-usage.patch
 create mode 100644 pkgs/by-name/ze/zen-browser-unwrapped/update.nix
 create mode 100644 pkgs/by-name/ze/zen-browser/package.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 40e1fb2cb913..6d953bc93166 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2075,6 +2075,10 @@ in
   your_spotify = runTest ./your_spotify.nix;
   zammad = runTest ./zammad.nix;
   zapret2 = runTest ./zapret2.nix;
+  zen-browser = runTest {
+    imports = [ ./firefox.nix ];
+    _module.args.firefoxPackage = pkgs.zen-browser;
+  };
   zenohd = runTest ./zenohd.nix;
   zerobyte = runTest ./zerobyte.nix;
   zeronet-conservancy = runTest ./zeronet-conservancy.nix;
diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
new file mode 100644
index 000000000000..1552fd104846
--- /dev/null
+++ b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
@@ -0,0 +1,238 @@
+{
+  buildMozillaMach,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  writeScriptBin,
+  runtimeShell,
+  rustPlatform,
+  vips,
+  lib,
+  fetchurl,
+  callPackage,
+  python3Minimal,
+  patch,
+  pkg-config,
+  nixosTests,
+  cargo,
+}:
+
+let
+  version = "1.23.4b";
+  firefoxVersion = "158.0.1";
+  surferRev = "b3fc8ab971bd5eb4dc680391c16324b4b80adfa8";
+  surferVersion = "1.14.9-unstable-2026-10-20";
+
+  firefoxSrc = fetchurl {
+    url = "https://archive.mozilla.org/pub/firefox/releases/${firefoxVersion}/source/firefox-${firefoxVersion}.source.tar.xz";
+    hash = "sha256-tb7/VfpzoppnSoZ9pZIvXXaZ9R41Hmu+RAX8xLpVqCQ=";
+  };
+
+  desktopSrc = fetchFromGitHub {
+    owner = "zen-browser";
+    repo = "desktop";
+    tag = version;
+    hash = "sha256-8hXSzjjCxDO/uLb2DgPYH8bgLXLjuM421FI7CD9fMU4=";
+    fetchSubmodules = true;
+  };
+
+  surferSrc = fetchFromGitHub {
+    owner = "zen-browser";
+    repo = "surfer";
+    rev = surferRev;
+    hash = "sha256-xg4MpAIetcAUOCyYDDMmM+ZD4DYFPLe+08y77G4B8So=";
+  };
+
+  patchedSurfer = buildNpmPackage {
+    pname = "surfer-patched";
+    version = surferVersion;
+
+    src = surferSrc;
+
+    nativeBuildInputs = [ pkg-config ];
+    # TODO: this should be in nativeBuildInputs, since sharp is only used during build, but it doesn't seem to be
+    # visible in there. why not?
+    buildInputs = [ vips ];
+
+    patches = [
+      ./patch-surfer-git-usage.patch
+    ];
+
+    npmDepsHash = "sha256-z7rqACW/s/hg98Ipa2UL9trsq39zY9KABQBSGjRtF8o=";
+    makeCacheWritable = true;
+  };
+
+  patchedSrc = buildNpmPackage (finalAttrs: {
+    pname = "firefox-zen-browser-src-patched";
+    inherit version;
+    inherit (patchedSurfer) buildInputs; # Requires surfer deps still because surfer is still in package.json
+
+    src = desktopSrc;
+
+    postUnpack = ''
+      tar xf ${firefoxSrc}
+      rm -rf source/engine
+      mv firefox-${firefoxVersion} source/engine
+    '';
+
+    npmDepsHash = "sha256-kBquKwMPQD/h50dFW4eST9shJq+xoOVX3uja2Mk8D5c=";
+
+    # Excluded from the npm dependencies fetcher: the postPatch hook applies the
+    # engine patches of the prepared source and requires the source tree of the
+    # build itself, which the fetcher does not have.
+    npmDeps = fetchNpmDeps {
+      inherit (finalAttrs) src;
+      hash = finalAttrs.npmDepsHash;
+      postPatch = "";
+      patches = [ ];
+    };
+
+    makeCacheWritable = true;
+
+    postConfigure = ''
+      rm -rf node_modules/@zen-browser/surfer
+      cp -a ${patchedSurfer}/lib/node_modules/@zen-browser/surfer/. node_modules/@zen-browser/surfer/
+      patchShebangs node_modules/@zen-browser/surfer
+    '';
+
+    # NOTE: this is used for the ffprefs step.
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      pname = "zen-browser-ffprefs";
+      inherit (finalAttrs) version src cargoRoot;
+      hash = "sha256-DZMwxeulQiIiSATU0MoyqiUMA0USZq6umhkr67hZH1Q=";
+    };
+    cargoRoot = "tools/ffprefs";
+
+    # Exposed so the update script can recalculate the cargo dependency hash.
+    passthru = {
+      inherit (finalAttrs) cargoDeps;
+    };
+
+    postPatch = ''
+      patchCount=0
+
+      trackPatch() {
+        patch -d "$PWD/engine" -p1 -l -i "$1"
+        patchCount=$((patchCount + 1))
+      }
+
+      for p in $(find ${patchedSurfer}/lib/node_modules/@zen-browser/surfer/template/patches.optional -name '*.patch' | LC_ALL=C sort); do
+        trackPatch "$p"
+      done
+
+      find src -type f ! -name '*.patch' ! -path 'src/node_modules/*' | LC_ALL=C sort | while read -r file; do
+        rel=''${file#src/}
+        target="engine/''${rel}"
+        mkdir -p "''${target%/*}"
+        cp "$file" "$target"
+      done
+
+      for p in $(find src -name '*.patch' | LC_ALL=C sort); do
+        trackPatch "$PWD/$p"
+      done
+
+      echo "applied $patchCount tracked patches"
+    '';
+
+    nativeBuildInputs = patchedSurfer.nativeBuildInputs ++ [
+      cargo
+      python3Minimal
+      patch
+      rustPlatform.cargoCheckHook
+      rustPlatform.cargoSetupHook
+      (writeScriptBin "iconutil" ''
+        #!${runtimeShell}
+        echo >&2 "$@"
+      '')
+      (writeScriptBin "sips" ''
+        #!${runtimeShell}
+        echo >&2 "$@"
+      '')
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      ./node_modules/.bin/surfer ci --brand release --display-version ${version}
+      SURFER_NO_TRACKED_PATCHES=1 npm run import
+      python scripts/update_en_US_packs.py
+
+      SURFER_MOZCONFIG_ONLY=1 ./node_modules/.bin/surfer build --skip-patch-check
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r engine $out
+
+      cd $out
+      for i in $(find . -type l); do
+        realpath=$(readlink $i)
+        rm $i
+        cp $realpath $i
+      done
+
+      runHook postInstall
+    '';
+
+    dontFixup = true;
+  });
+in
+(buildMozillaMach {
+  pname = "zen-browser";
+  packageVersion = version;
+  version = firefoxVersion;
+  applicationName = "zen";
+  binaryName = "zen";
+  branding = "browser/branding/release";
+
+  src = patchedSrc;
+
+  extraConfigureFlags = [
+    "--with-app-basename=Zen"
+  ];
+
+  tests = { inherit (nixosTests) zen-browser; };
+  updateScript = callPackage ./update.nix {
+    attrPath = "zen-browser-unwrapped";
+  };
+
+  # Fetchers and version keys exposed to the update script.
+  extraPassthru = {
+    inherit
+      desktopSrc
+      firefoxSrc
+      firefoxVersion
+      patchedSurfer
+      surferSrc
+      surferVersion
+      ;
+  };
+
+  meta = {
+    description = "Firefox based browser with a focus on privacy and customization";
+    homepage = "https://zen-browser.app ";
+    downloadPage = "https://zen-browser.app/download";
+    changelog = "https://zen-browser.app/release-notes/#${version}";
+    maintainers = with lib.maintainers; [
+      matthewpi
+      titaniumtown
+      eveeifyeve
+      _0x4bs3nt
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    # since Firefox 60, build on 32-bit platforms fails with "out of memory".
+    # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
+    maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
+    license = lib.licenses.mpl20;
+    mainProgram = "zen";
+  };
+}).override
+  {
+    enableAddonSigning = false;
+    enableAddonSideload = true;
+    enableCrashReporter = false;
+    enableOfficialBranding = true;
+  }
diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/patch-surfer-git-usage.patch b/pkgs/by-name/ze/zen-browser-unwrapped/patch-surfer-git-usage.patch
new file mode 100644
index 000000000000..f9468d0c99ae
--- /dev/null
+++ b/pkgs/by-name/ze/zen-browser-unwrapped/patch-surfer-git-usage.patch
@@ -0,0 +1,424 @@
+diff --git a/src/commands/build.ts b/src/commands/build.ts
+index 8b8195125877..5990c55fef10 100644
+--- a/src/commands/build.ts
++++ b/src/commands/build.ts
+@@ -1,7 +1,6 @@
+ // This Source Code Form is subject to the terms of the Mozilla Public
+ // License, v. 2.0. If a copy of the MPL was not distributed with this
+ // file, You can obtain one at http://mozilla.org/MPL/2.0/.
+-import execa from 'execa'
+ import { existsSync, readFileSync, writeFileSync } from 'node:fs'
+ import { join, resolve } from 'node:path'
+ import { bin_name, config } from '..'
+@@ -27,24 +26,12 @@ const applyConfig = async (os: string) => {
+ 
+   const brandingKey = dynamicConfig.get('brand')
+ 
+-  let changeset
+-
+-  try {
+-    // Retrieve changeset
+-    const { stdout } = await execa('git', ['rev-parse', 'HEAD'])
+-    changeset = stdout.trim()
+-  } catch (error) {
+-    log.warning(
+-      'Surfer expects that you are building your browser with git as your version control'
+-    )
+-    log.warning(
+-      'If you are using some other version control system, please migrate to git'
+-    )
+-    log.warning('Otherwise, you can setup git in this folder by running:')
+-    log.warning('   |git init|')
+-
+-    throw error
+-  }
++  // Surfer derived the changeset below from |git rev-parse HEAD|. Builds
++  // made with nixpkgs have no git repository available, so the display
++  // version of the brand is used instead. Configuration only requires a
++  // non-empty changeset; it is informational metadata from the build config.
++  const brandingConfig: BrandInfo | undefined = config.brands[brandingKey]
++  const version = brandingConfig?.release?.displayVersion || '1.0.0'
+ 
+   const templateOptions = {
+     name: config.name,
+@@ -56,7 +43,7 @@ const applyConfig = async (os: string) => {
+       ? 'browser/branding/' + brandingKey
+       : 'browser/branding/unofficial',
+     binName: config.binaryName,
+-    changeset,
++    changeset: version,
+   }
+ 
+   const commonConfig = stringTemplate(
+@@ -104,9 +91,6 @@ const applyConfig = async (os: string) => {
+ 
+   // We need to install the browser display version inside of browser/config/version.txt
+   // and browser/config/version_display.txt
+-  const brandingConfig: BrandInfo | undefined = config.brands[brandingKey]
+-  const version = brandingConfig?.release?.displayVersion || '1.0.0'
+-
+   log.debug(`Writing ${version} to the browser version files`)
+   writeFileSync(join(ENGINE_DIR, 'browser/config/version.txt'), version)
+   writeFileSync(join(ENGINE_DIR, 'browser/config/version_display.txt'), version)
+diff --git a/src/commands/discard.ts b/src/commands/discard.ts
+index e4f686691f9a..0b0221799d98 100644
+--- a/src/commands/discard.ts
++++ b/src/commands/discard.ts
+@@ -1,23 +1,10 @@
+ // This Source Code Form is subject to the terms of the Mozilla Public
+ // License, v. 2.0. If a copy of the MPL was not distributed with this
+ // file, You can obtain one at http://mozilla.org/MPL/2.0/.
+-import execa from 'execa'
+-import { existsSync, statSync } from 'node:fs'
+-import { resolve } from 'node:path'
+ import { log } from '../log'
+-import { ENGINE_DIR } from '../constants'
+ 
+ export const discard = async (file: string): Promise<void> => {
+-  const realFile = resolve(ENGINE_DIR, file)
+-
+-  log.info(`Discarding ${realFile}...`)
+-
+-  if (!existsSync(realFile)) throw new Error(`File ${realFile} does not exist`)
+-  if (!statSync(realFile).isFile()) throw new Error('Target must be a file.')
+-
+-  try {
+-    await execa('git', ['restore', file], { cwd: ENGINE_DIR })
+-  } catch {
+-    log.warning(`The file ${file} was not changed`)
+-  }
++  log.error(
++    `This surfer build does not use git, so it cannot discard changes of ${file}. Please redownload the engine instead.`
++  )
+ }
+diff --git a/src/commands/download/addon.ts b/src/commands/download/addon.ts
+index 8610fbe7b8cd..36218a95f816 100644
+--- a/src/commands/download/addon.ts
++++ b/src/commands/download/addon.ts
+@@ -216,18 +216,9 @@ ${runTree(files, '')}`
+ }
+ 
+ export async function initializeAddon(addon: AddonInfo & { name: string }) {
+-  const outPath = join(ENGINE_DIR, 'browser', 'extensions', addon.name)
+-
+-  log.info(`Initializing addon...`)
+-
+-  await configDispatch('git', {
+-    args: ['add', '-f', '.'],
+-    cwd: outPath,
+-  })
+-  await configDispatch('git', {
+-    args: ['commit', '-m', addon.name],
+-    cwd: ENGINE_DIR,
+-  })
++  log.info(
++    'Skipping addon initialization as this surfer build has no git available'
++  )
+ }
+ 
+ export async function addAddonsToMozBuild(
+diff --git a/src/commands/export-file.ts b/src/commands/export-file.ts
+index e20a92d36dce..44fe3e2ef6c5 100644
+--- a/src/commands/export-file.ts
++++ b/src/commands/export-file.ts
+@@ -1,56 +1,16 @@
+ // This Source Code Form is subject to the terms of the Mozilla Public
+ // License, v. 2.0. If a copy of the MPL was not distributed with this
+ // file, You can obtain one at http://mozilla.org/MPL/2.0/.
+-import execa from 'execa'
+-import { existsSync, writeFileSync } from 'node:fs'
+-import { basename, resolve } from 'node:path'
+ import { log } from '../log'
+-import { ENGINE_DIR, SRC_DIR } from '../constants'
+-import { delay, ensureDirectory } from '../utils'
++import { basename } from 'node:path'
+ 
+ export const getPatchName = (file: string): string =>
+   `${basename(file).replace(/\./g, '-')}.patch`
+ 
++// Exporting a patch relies on git history of the engine to compute a diff.
++// This surfer build does not use git, so this command is not available.
+ export const exportFile = async (file: string): Promise<void> => {
+-  log.info(`Exporting ${file}...`)
+-
+-  if (!existsSync(resolve(ENGINE_DIR, file)))
+-    throw new Error(
+-      `File ${file} could not be found in engine directory. Check the path for any mistakes and try again.`
+-    )
+-
+-  const proc = await execa(
+-    'git',
+-    [
+-      'diff',
+-      '--src-prefix=a/',
+-      '--dst-prefix=b/',
+-      '--full-index',
+-      resolve(ENGINE_DIR, file),
+-    ],
+-    {
+-      cwd: ENGINE_DIR,
+-      stripFinalNewline: false,
+-    }
++  log.error(
++    `This surfer build does not use git, so it cannot export ${file} as a patch.`
+   )
+-  const name = getPatchName(file)
+-  const patchPath = file.replace(/\./g, '-').split('/').slice(0, -1)
+-
+-  await ensureDirectory(resolve(SRC_DIR, ...patchPath))
+-
+-  if (proc.stdout.length >= 8000) {
+-    log.warning('')
+-    log.warning(
+-      `Exported patch is over 8000 characters. This patch may become hard to manage in the future.`
+-    )
+-    log.warning(
+-      `We recommend trying to decrease your patch size by making minimal edits to the source.`
+-    )
+-    log.warning('')
+-    await delay(2000)
+-  }
+-
+-  writeFileSync(resolve(SRC_DIR, ...patchPath, name), proc.stdout)
+-  log.info(`Wrote "${name}" to patches directory.`)
+-  console.log()
+ }
+diff --git a/src/commands/init.ts b/src/commands/init.ts
+index 45ac07c57aa9..d8e44b9d093d 100644
+--- a/src/commands/init.ts
++++ b/src/commands/init.ts
+@@ -6,7 +6,6 @@ import { existsSync, readFileSync } from 'node:fs'
+ import { resolve } from 'node:path'
+ import { bin_name } from '..'
+ import { log } from '../log'
+-import { config, configDispatch } from '../utils'
+ 
+ export const init = async (directory: Command | string): Promise<void> => {
+   const cwd = process.cwd()
+@@ -36,53 +35,11 @@ export const init = async (directory: Command | string): Promise<void> => {
+ 
+   version = version.trim().replace(/\\n/g, '')
+ 
+-  if (process.env.ZEN_DOWNLOAD_DONT_INIT_GIT === '1') {
+-    log.info(
+-      'Skipping git initialization as ZEN_DOWNLOAD_DONT_INIT_GIT is set to 1'
+-    )
+-    return
+-  }
+-
+-  // TODO: Use bash on windows, this may significantly improve performance.
+-  // Still needs testing though
+-  log.info('Initializing git, this may take some time')
+-
+-  await configDispatch('git', {
+-    args: ['init'],
+-    cwd: absoluteInitDirectory,
+-  })
+-
+-  await configDispatch('git', {
+-    args: ['checkout', '--orphan', version],
+-    cwd: absoluteInitDirectory,
+-  })
+-
+-  await configDispatch('git', {
+-    args: ['add', '-f', '.'],
+-    cwd: absoluteInitDirectory,
+-  })
+-
+-  await configDispatch('git', {
+-    args: ['config', 'commit.gpgsign', 'false'],
+-    cwd: absoluteInitDirectory,
+-  })
+-
+-  await configDispatch('git', {
+-    args: ['config', 'core.safecrlf', 'false'],
+-    cwd: absoluteInitDirectory,
+-  })
+-
+-  log.info('Committing...')
+-
+-  await configDispatch('git', {
+-    args: ['commit', '-aqm', `"Firefox ${version}"`],
+-    cwd: absoluteInitDirectory,
+-    // Committing can fail for configuration issues: see https://github.com/zen-browser/desktop/issues/1877
+-    killOnError: true,
+-  })
+-
+-  await configDispatch('git', {
+-    args: ['checkout', '-b', config.name.toLowerCase().replace(/\s/g, '_')],
+-    cwd: absoluteInitDirectory,
+-  })
++  // Surfer tracks the Firefox tree with git on dev machines, which patches are
++  // also kept up to date with. The nixpkgs build works without git available,
++  // so no initialization is possible or necessary.
++  log.info(
++    'Skipping git initialization as this surfer build has no git available'
++  )
++  return
+ }
+diff --git a/src/commands/patches/command.ts b/src/commands/patches/command.ts
+index bf50a5c1f78a..22b4f4b087e4 100644
+--- a/src/commands/patches/command.ts
++++ b/src/commands/patches/command.ts
+@@ -205,13 +205,20 @@ async function importInternalPatch(): Promise<Task> {
+ }
+ 
+ export async function applyPatches(): Promise<void> {
++  // When building with nix, patch application is done by nix itself: the
++  // tracked patches (surfer's internal ones and the project's *.patch files)
++  // are applied with GNU patch and the src folders are mirrored into the
++  // engine by the build, so skip both of them here. Surfer still applies the
++  // generated branding patches.
++  const nixAppliesPatches = process.env.SURFER_NO_TRACKED_PATCHES === '1'
+   const canDoBrandingPatch = process.env.SURFER_NO_BRANDING_PATCH !== 'true'
+-  let tasks = [
+-    await importInternalPatch(),
+-    canDoBrandingPatch ? importMelonPatches() : undefined,
+-    await importFolders(),
+-    await importGitPatch(),
++
++  const tasks = [
++    ...(nixAppliesPatches ? [] : [await importInternalPatch()]),
++    ...(canDoBrandingPatch ? [importMelonPatches()] : []),
++    ...(nixAppliesPatches ? [] : [await importFolders()]),
++    ...(nixAppliesPatches ? [] : [await importGitPatch()]),
+     await importCertPatches(),
+-  ].filter((task) => task !== undefined) as Task[]
++  ]
+   await new TaskList(tasks).run()
+ }
+diff --git a/src/commands/patches/git-patch.ts b/src/commands/patches/git-patch.ts
+index e26efbbd4e02..b08be72d1596 100644
+--- a/src/commands/patches/git-patch.ts
++++ b/src/commands/patches/git-patch.ts
+@@ -11,22 +11,27 @@ export interface IGitPatch extends IMelonPatch {
+   path: string
+ }
+ 
++// Surfer normally applies patches with `git apply`. The nixpkgs build of
++// zen-browser has no git available, so GNU patch is used instead. As upstream
++// did, an already applied patch is reverted first so it can be re-applied.
++// GNU patch exits non-zero when it fails to reverse the patch, which means it
++// was not applied yet.
+ export async function apply(path: string): Promise<void> {
+   try {
+-    await execa('git', ['apply', '-R', ...PATCH_ARGS, path], {
+-      cwd: ENGINE_DIR,
+-    })
++    await execa(
++      'patch',
++      [...PATCH_ARGS, '--quiet', '--reverse', '-i', path],
++      { cwd: ENGINE_DIR }
++    )
+   } catch {
+-    // If the patch has already been applied, we want to revert it. Because
+-    // there is no good way to check this we are just going to catch and
+-    // discard the error
++    // The patch has not been applied yet, so there is nothing to revert
+     undefined
+   }
+ 
+   const { stdout, exitCode } = await execa(
+-    'git',
+-    ['apply', ...PATCH_ARGS, path],
+-    { cwd: ENGINE_DIR }
++    'patch',
++    [...PATCH_ARGS, '--forward', '-i', path],
++    { cwd: ENGINE_DIR, all: true }
+   )
+ 
+   if (exitCode != 0) log.error(stdout)
+diff --git a/src/commands/reset.ts b/src/commands/reset.ts
+index 3715ebb532fb..1185c2d4a1c3 100644
+--- a/src/commands/reset.ts
++++ b/src/commands/reset.ts
+@@ -1,27 +1,10 @@
+ // This Source Code Form is subject to the terms of the Mozilla Public
+ // License, v. 2.0. If a copy of the MPL was not distributed with this
+ // file, You can obtain one at http://mozilla.org/MPL/2.0/.
+-import execa from 'execa'
+-
+-import { bin_name } from '..'
+-import { ENGINE_DIR } from '../constants'
+ import { log } from '../log'
+ 
+ export const reset = async (): Promise<void> => {
+-  log.warning(`This will remove any changes that you have made to firefox`)
+-  log.warning(
+-    `If you have made changes to firefox's internal files, save them with |${bin_name} export [filename]|`
+-  )
+-  await log.hardWarning(
+-    `You will need to run |${bin_name} import| to bring back your saved changes`
++  log.error(
++    'This surfer build does not use git, so it cannot reset the engine. Please redownload the engine instead.'
+   )
+-
+-  log.info('Unstaging changes...')
+-  await execa('git', ['reset'], { cwd: ENGINE_DIR })
+-
+-  log.info('Reverting uncommitted changes...')
+-  await execa('git', ['checkout', '.'], { cwd: ENGINE_DIR })
+-
+-  log.info('Removing all untracked files...')
+-  await execa('git', ['clean', '-fdx'], { cwd: ENGINE_DIR })
+ }
+diff --git a/src/commands/status.ts b/src/commands/status.ts
+index cdfcc6ff1ac3..1924e777639b 100644
+--- a/src/commands/status.ts
++++ b/src/commands/status.ts
+@@ -1,33 +1,10 @@
+ // This Source Code Form is subject to the terms of the Mozilla Public
+ // License, v. 2.0. If a copy of the MPL was not distributed with this
+ // file, You can obtain one at http://mozilla.org/MPL/2.0/.
+-import { existsSync } from 'node:fs'
+ import { log } from '../log'
+-import { BIN_NAME, ENGINE_DIR } from '../constants'
+-import { dispatch, hasConfig } from '../utils'
+ 
+ export const status = async (): Promise<void> => {
+-  const configExists = hasConfig()
+-  const engineExists = existsSync(ENGINE_DIR)
+-
+-  if (!configExists && !engineExists) {
+-    log.info(
+-      `Surfer doesn't appear to be setup for this project. You can set it up by running |${BIN_NAME} setup-project|`
+-    )
+-
+-    return
+-  }
+-
+-  if (engineExists) {
+-    log.info("The following changes have been made to firefox's source code")
+-    await dispatch('git', ['diff'], ENGINE_DIR)
+-
+-    return
+-  } else {
+-    log.info(
+-      `It appears that ${BIN_NAME} has been configured, but you haven't run |${BIN_NAME} download|`
+-    )
+-
+-    return
+-  }
++  log.info(
++    'This surfer build does not use git, so it cannot show the changes made to firefox'
++  )
+ }
+diff --git a/src/constants/index.ts b/src/constants/index.ts
+index 26891ab9de86..f241fef2acd0 100644
+--- a/src/constants/index.ts
++++ b/src/constants/index.ts
+@@ -11,11 +11,9 @@ export const BIN_NAME = 'surfer'
+ export const BUILD_TARGETS = ['linux', 'windows', 'macos']
+ export const ARCHITECTURE = ['i686', 'x86_64']
+ 
+-export const PATCH_ARGS = [
+-  '--ignore-space-change',
+-  '--ignore-whitespace',
+-  '--verbose',
+-]
++// Applied through GNU patch, not `git apply`, because the nixpkgs build runs
++// without git available.
++export const PATCH_ARGS = ['-p1', '-l']
+ 
+ export const ENGINE_DIR = resolve(process.cwd(), 'engine')
+ export const SRC_DIR = resolve(process.cwd(), 'src')
diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/update.nix b/pkgs/by-name/ze/zen-browser-unwrapped/update.nix
new file mode 100644
index 000000000000..31aba3ad2ea6
--- /dev/null
+++ b/pkgs/by-name/ze/zen-browser-unwrapped/update.nix
@@ -0,0 +1,99 @@
+{
+  writeScript,
+  lib,
+  runtimeShell,
+  git,
+  nix,
+  common-updater-scripts,
+  coreutils,
+  curl,
+  jq,
+  nix-update,
+  attrPath ? "zen-browser-unwrapped",
+}:
+
+writeScript "update-${attrPath}" ''
+  #!${runtimeShell}
+  PATH=${
+    lib.makeBinPath [
+      common-updater-scripts
+      coreutils
+      curl
+      git
+      jq
+      nix
+      nix-update
+    ]
+  }
+
+  set -euo pipefail
+
+  packageFile=pkgs/by-name/ze/zen-browser-unwrapped/package.nix
+
+  if [[ ! -e $packageFile ]]; then
+    echo "error: run this updater with the Nixpkgs repository root as the working directory" >&2
+    exit 1
+  fi
+
+  zenVersion="$(curl --fail --silent --show-error \
+    https://api.github.com/repos/zen-browser/desktop/releases/latest | jq -er .tag_name)"
+
+  current="$(nix-instantiate --eval --strict --json -E '
+    let
+      tree = import ./.;
+      pkgs = if builtins.isFunction tree then tree { } else tree;
+    in
+    {
+      version = pkgs.zen-browser-unwrapped.version;
+      firefoxVersion = pkgs.zen-browser-unwrapped.firefoxVersion;
+      surferRev = pkgs.zen-browser-unwrapped.surferSrc.rev;
+    }')"
+  currentVersion="$(jq -er .version <<<"$current")"
+  currentFirefoxVersion="$(jq -er .firefoxVersion <<<"$current")"
+  currentSurferRev="$(jq -er .surferRev <<<"$current")"
+
+  # Update the Zen version and its desktop source, including its hash.
+  if [[ "$zenVersion" != "$currentVersion" ]]; then
+    update-source-version "${attrPath}" "$zenVersion" \
+      --version-key=version --source-key=desktopSrc --file="$packageFile"
+  else
+    echo "Zen Browser is already at $zenVersion"
+  fi
+
+  surferRev="$(curl --fail --silent --show-error \
+    https://api.github.com/repos/zen-browser/surfer/commits/HEAD | jq -er .sha)"
+  if [[ "$surferRev" != "$currentSurferRev" ]]; then
+    surferCommit="$(curl --fail --silent --show-error \
+      "https://api.github.com/repos/zen-browser/surfer/commits/$surferRev")"
+    surferCommitDate="$(jq -er '.commit.committer.date' <<<"$surferCommit")"
+    surferVersionBase="$(curl --fail --silent --show-error \
+      "https://raw.githubusercontent.com/zen-browser/surfer/$surferRev/package.json" \
+      | jq -er .version)"
+
+    # A revision-only update does not require a different source hash, e.g. for
+    # merge commits whose tree is identical, hence --ignore-same-hash.
+    update-source-version "${attrPath}" "$surferVersionBase-unstable-''${surferCommitDate%T*}" \
+      --version-key=surferVersion --source-key=surferSrc --rev="$surferRev" \
+      --file="$packageFile" --ignore-same-hash
+
+    nix-update --version=skip --no-src "${attrPath}.patchedSurfer" --override-filename "$packageFile"
+  else
+    echo "surfer is already pinned at $surferRev"
+  fi
+
+  firefoxVersion="$(curl --fail --silent --show-error \
+    "https://raw.githubusercontent.com/zen-browser/desktop/$zenVersion/surfer.json" \
+    | jq -er '.version.version')"
+  if [[ "$firefoxVersion" != "$currentFirefoxVersion" ]]; then
+    update-source-version "${attrPath}" "$firefoxVersion" \
+      --version-key=firefoxVersion --source-key=firefoxSrc --file="$packageFile"
+  else
+    echo "Firefox is already at $firefoxVersion"
+  fi
+
+  if [[ "$zenVersion" != "$currentVersion" || "$firefoxVersion" != "$currentFirefoxVersion" ]]; then
+    nix-update --version=skip --no-src "${attrPath}.src" --override-filename "$packageFile"
+  fi
+
+  echo "zen-browser-unwrapped is at $zenVersion with Firefox $firefoxVersion"
+''
diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
new file mode 100644
index 000000000000..42d17e6f0d3a
--- /dev/null
+++ b/pkgs/by-name/ze/zen-browser/package.nix
@@ -0,0 +1,4 @@
+{ wrapFirefox, zen-browser-unwrapped }:
+wrapFirefox zen-browser-unwrapped {
+  hasMozSystemDirPatch = true;
+}
