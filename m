From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] slippi-launcher: init at 2.15.2
Date: Sat, 12 Dec 2026 07:17:44 +0000
Message-ID: <601184.patch.f7d7dae042c4@nixpkgs.nixlore.dev>
In-Reply-To: <601184@nixpkgs.nixlore.dev>
References: <601184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601184/commits/f7d7dae042c44ec09b14f43489af105b262bdfa4
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../slippi-launcher/better-sqlite3-12.patch   |  37 +++
 .../build-config-from-env.patch               |  25 ++
 pkgs/by-name/sl/slippi-launcher/package.nix   | 244 ++++++++++++++++++
 .../sl/slippi-launcher/system-dolphin.patch   | 206 +++++++++++++++
 4 files changed, 512 insertions(+)
 create mode 100644 pkgs/by-name/sl/slippi-launcher/better-sqlite3-12.patch
 create mode 100644 pkgs/by-name/sl/slippi-launcher/build-config-from-env.patch
 create mode 100644 pkgs/by-name/sl/slippi-launcher/package.nix
 create mode 100644 pkgs/by-name/sl/slippi-launcher/system-dolphin.patch

diff --git a/pkgs/by-name/sl/slippi-launcher/better-sqlite3-12.patch b/pkgs/by-name/sl/slippi-launcher/better-sqlite3-12.patch
new file mode 100644
index 000000000000..b366684a4555
--- /dev/null
+++ b/pkgs/by-name/sl/slippi-launcher/better-sqlite3-12.patch
@@ -0,0 +1,37 @@
+diff --git a/release/app/package-lock.json b/release/app/package-lock.json
+--- a/release/app/package-lock.json
++++ b/release/app/package-lock.json
+@@ -10,7 +10,7 @@
+       "hasInstallScript": true,
+       "license": "GPL-3.0",
+       "dependencies": {
+-        "better-sqlite3": "^11.8.1",
++        "better-sqlite3": "^12.11.1",
+         "kysely": "^0.28.17",
+         "kysely-sqlite-worker": "^1.2.1",
+         "threads": "^1.6.5",
+@@ -38,9 +38,9 @@
+       "license": "MIT"
+     },
+     "node_modules/better-sqlite3": {
+-      "version": "11.10.0",
+-      "resolved": "https://registry.npmjs.org/better-sqlite3/-/better-sqlite3-11.10.0.tgz",
+-      "integrity": "sha512-EwhOpyXiOEL/lKzHz9AW1msWFNzGc/z+LzeB3/jnFJpxu+th2yqvzsSWas1v9jgs9+xiXJcD5A8CJxAG2TaghQ==",
++      "version": "12.11.1",
++      "resolved": "https://registry.npmjs.org/better-sqlite3/-/better-sqlite3-12.11.1.tgz",
++      "integrity": "sha512-dq9AtApgg5PGFtBzPFSBl3HZQjHok5gaQCM6zh2Yk0aSmDCs1CbnVI8/HgASQkNKsWFpseIO9beg5xxpYhbIfA==",
+       "hasInstallScript": true,
+       "license": "MIT",
+       "dependencies": {
+diff --git a/release/app/package.json b/release/app/package.json
+--- a/release/app/package.json
++++ b/release/app/package.json
+@@ -15,7 +15,7 @@
+     "postinstall": "npm run electron-rebuild && npm run link-modules"
+   },
+   "dependencies": {
+-    "better-sqlite3": "^11.8.1",
++    "better-sqlite3": "^12.11.1",
+     "kysely": "^0.28.17",
+     "kysely-sqlite-worker": "^1.2.1",
+     "threads": "^1.6.5",
diff --git a/pkgs/by-name/sl/slippi-launcher/build-config-from-env.patch b/pkgs/by-name/sl/slippi-launcher/build-config-from-env.patch
new file mode 100644
index 000000000000..88559d6eb4c3
--- /dev/null
+++ b/pkgs/by-name/sl/slippi-launcher/build-config-from-env.patch
@@ -0,0 +1,25 @@
+diff --git a/.erb/configs/webpack.config.base.ts b/.erb/configs/webpack.config.base.ts
+--- a/.erb/configs/webpack.config.base.ts
++++ b/.erb/configs/webpack.config.base.ts
+@@ -73,6 +73,21 @@
+       DEBUG_REPLAY_DATABASE: null,
+     }),
+ 
++    // Build-time configuration, normally supplied via .env. Listed without
++    // defaults so the build fails if any of them are missing.
++    new webpack.EnvironmentPlugin([
++      "FIREBASE_API_KEY",
++      "FIREBASE_AUTH_DOMAIN",
++      "FIREBASE_DATABASE_URL",
++      "FIREBASE_PROJECT_ID",
++      "FIREBASE_STORAGE_BUCKET",
++      "FIREBASE_MESSAGING_SENDER_ID",
++      "FIREBASE_APP_ID",
++      "FIREBASE_MEASUREMENT_ID",
++      "SLIPPI_WS_SERVER",
++      "SLIPPI_GRAPHQL_ENDPOINT",
++    ]),
++
+     new webpack.DefinePlugin({
+       __VERSION__: JSON.stringify(pkg.version),
+       __DATE__: JSON.stringify(buildDate),
diff --git a/pkgs/by-name/sl/slippi-launcher/package.nix b/pkgs/by-name/sl/slippi-launcher/package.nix
new file mode 100644
index 000000000000..f4477ceac4cc
--- /dev/null
+++ b/pkgs/by-name/sl/slippi-launcher/package.nix
@@ -0,0 +1,244 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  python3,
+  perl,
+  electron_43,
+  dolphin-emu-slippi,
+  slippi-ishiiruka,
+  slippi-ishiiruka-playback,
+  nix-update-script,
+  darwin,
+}:
+
+let
+  # Defaults for system-dolphin.patch. Compiled into the app rather than set by a
+  # wrapper so they also apply when macOS starts it from Finder; the environment
+  # still overrides them. Ishiiruka only builds for x86_64-linux (upstream's macOS
+  # build is Intel-only), so elsewhere the launcher downloads it as upstream does.
+  dolphinDefaults = {
+    SLIPPI_LAUNCHER_DISABLE_UPDATES = "1";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    SLIPPI_NETPLAY_DOLPHIN_PATH = lib.getExe slippi-ishiiruka;
+    SLIPPI_NETPLAY_DOLPHIN_SYS_DIR = "${slippi-ishiiruka}/share/slippi-ishiiruka/sys";
+    SLIPPI_NETPLAY_BETA_DOLPHIN_PATH = lib.getExe dolphin-emu-slippi;
+    SLIPPI_NETPLAY_BETA_DOLPHIN_SYS_DIR = "${dolphin-emu-slippi}/share/slippi-dolphin/sys";
+    SLIPPI_PLAYBACK_DOLPHIN_PATH = lib.getExe slippi-ishiiruka-playback;
+    SLIPPI_PLAYBACK_DOLPHIN_SYS_DIR = "${slippi-ishiiruka-playback}/share/slippi-ishiiruka-playback/sys";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin (
+    let
+      app = "${dolphin-emu-slippi}/Applications/Slippi_Dolphin.app";
+    in
+    {
+      SLIPPI_NETPLAY_BETA_DOLPHIN_PATH = "${app}/Contents/MacOS/Slippi_Dolphin";
+      SLIPPI_NETPLAY_BETA_DOLPHIN_SYS_DIR = "${app}/Contents/Resources/Sys";
+    }
+  );
+in
+buildNpmPackage (finalAttrs: {
+  pname = "slippi-launcher";
+  version = "2.15.2";
+
+  src = fetchFromGitHub {
+    owner = "project-slippi";
+    repo = "slippi-launcher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0JNxMaRihgm7cthRaWX4lY4fRBfn7/aIpjwOH25pD0A=";
+  };
+
+  patches = [
+    # better-sqlite3 11.x doesn't build against the V8 in any electron still in nixpkgs;
+    # 12.x is a drop-in replacement with the same dependency tree.
+    ./better-sqlite3-12.patch
+    # Read build-time config from the environment instead of a .env file.
+    ./build-config-from-env.patch
+    # Use the Dolphins given by SLIPPI_*_DOLPHIN_{PATH,SYS_DIR} instead of downloading
+    # and updating them, and honour SLIPPI_LAUNCHER_DISABLE_UPDATES; see dolphinDefaults.
+    ./system-dolphin.patch
+  ];
+
+  npmDepsHash = "sha256-7Map5OloU9RGQa4hASsQzTLF6Z9Oo1uzjHW5S/reHQA=";
+
+  # Native deps (better-sqlite3) live in a second lockfile, electron-react-boilerplate style.
+  extraNpmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-app-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/release/app";
+    patches = [ ./better-sqlite3-12.patch ];
+    patchFlags = [ "-p3" ];
+    hash = "sha256-bS0Utqpgbm+Ts+D+uYkq/iu4gpTeojeikYjzipmr6/4=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  makeCacheWritable = true;
+
+  # Root postinstall only does native-dep linting, electron-builder install-app-deps
+  # and a dev-only DLL bundle; release/app is handled in preBuild.
+  npmFlags = [ "--ignore-scripts" ];
+  npmRebuildFlags = [ "--ignore-scripts" ];
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    NODE_OPTIONS = "--max-old-space-size=6144";
+
+    # Upstream supplies these from a CI secret. They are public client identifiers
+    # shipped in every official release; without them login and Dolphin updates fail.
+    FIREBASE_API_KEY = "AIzaSyAuQqc_wgqcUu3FqrICEPZ9Av_hPxMR_i4";
+    FIREBASE_AUTH_DOMAIN = "slippi.firebaseapp.com";
+    FIREBASE_DATABASE_URL = "https://slippi.firebaseio.com";
+    FIREBASE_PROJECT_ID = "slippi";
+    FIREBASE_STORAGE_BUCKET = "slippi.appspot.com";
+    FIREBASE_MESSAGING_SENDER_ID = "101358986051";
+    FIREBASE_APP_ID = "1:101358986051:web:1e361ce2a76dfd1b0f85f6";
+    FIREBASE_MEASUREMENT_ID = "G-VNB1EB87Y2";
+    SLIPPI_WS_SERVER = "ws://broadcast-dot-slippi.uc.r.appspot.com/";
+    SLIPPI_GRAPHQL_ENDPOINT = "https://internal.slippi.gg/graphql";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    python3 # node-gyp
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ copyDesktopItems ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.autoSignDarwinBinariesHook
+    perl # bufferutil's binding.gyp probes the clang version with it
+  ];
+
+  postPatch = ''
+    # No .git in the source tarball, and keep the build reproducible.
+    substituteInPlace .erb/configs/webpack.config.base.ts \
+      --replace-fail 'execSync("git rev-parse --short HEAD").toString().trim()' '"v${finalAttrs.version}"' \
+      --replace-fail 'new Date().toISOString()' 'new Date(Number(process.env.SOURCE_DATE_EPOCH) * 1000).toISOString()'
+
+    # process.resourcesPath points at nixpkgs electron's own resources when we
+    # run app.asar through it; resolve relative to the asar instead.
+    substituteInPlace src/main/util.ts \
+      --replace-fail 'path.join(process.resourcesPath, "assets")' 'path.join(path.dirname(app.getAppPath()), "assets")'
+
+    # First import of the main process, so it runs before anything reads them.
+    cat > src/main/nixpkgs_defaults.ts <<'EOF'
+    ${lib.concatMapAttrsStringSep "\n" (
+      name: value: "process.env.${name} ??= ${builtins.toJSON value};"
+    ) dolphinDefaults}
+    EOF
+    sed -i '1i import "./nixpkgs_defaults";' src/main/main.ts
+  '';
+
+  preBuild = ''
+    pushd release/app
+
+    rm -r "$npm_config_cache"
+    npmDeps="$extraNpmDeps" npmConfigHook
+
+    # Build native addons (better-sqlite3, bufferutil, utf-8-validate) against
+    # electron's headers instead of using/fetching prebuilt binaries.
+    find node_modules -name prebuilds -type d -prune -exec rm -rf {} +
+    export npm_config_nodedir=${electron_43.headers}
+    export npm_config_build_from_source=true
+    npm rebuild
+
+    popd
+
+    # link-modules.ts
+    ln -s ../release/app/node_modules src/node_modules
+  '';
+
+  postBuild = ''
+    cp -r ${electron_43.dist} electron-dist
+    chmod -R u+w electron-dist
+
+    npm exec electron-builder -- \
+      --dir \
+      --publish never \
+      -c.electronDist=electron-dist \
+      -c.electronVersion=${electron_43.version} \
+      -c.npmRebuild=false \
+      ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+        -c.mac.identity=null \
+        -c.mac.target=dir \
+        ${if stdenv.hostPlatform.isAarch64 then "--arm64" else "--x64"} \
+      ''}
+  '';
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/share/slippi-launcher
+    cp -r release/build/*-unpacked/resources $out/share/slippi-launcher/
+
+    for icon in assets/icons/*.png; do
+      install -Dm644 "$icon" \
+        $out/share/icons/hicolor/$(basename "$icon" .png)/apps/slippi-launcher.png
+    done
+
+    makeWrapper ${lib.getExe electron_43} $out/bin/slippi-launcher \
+      --add-flags $out/share/slippi-launcher/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --set-default ELECTRON_IS_DEV 0 \
+      --inherit-argv0
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/{Applications,bin}
+    cp -r release/build/mac*/"Slippi Launcher.app" $out/Applications/
+    makeWrapper "$out/Applications/Slippi Launcher.app/Contents/MacOS/Slippi Launcher" \
+      $out/bin/slippi-launcher
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "slippi-launcher";
+      desktopName = "Slippi Launcher";
+      comment = "Launch Slippi Online, browse and watch saved replays";
+      exec = "slippi-launcher %U";
+      icon = "slippi-launcher";
+      startupWMClass = "Slippi Launcher";
+      mimeTypes = [ "x-scheme-handler/slippi" ];
+      categories = [ "Game" ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--custom-dep"
+      "extraNpmDeps"
+    ];
+  };
+
+  meta = {
+    description = "Launcher for Slippi Online and Super Smash Bros. Melee replays";
+    longDescription = ''
+      The Slippi Launcher is a one stop shop for everything Slippi related:
+      playing Slippi Online, launching and analyzing replays, and more.
+
+      This package does not update itself, and runs the Slippi Dolphins from
+      nixpkgs instead of downloading them: all of them on Linux, and the beta
+      netplay Dolphin on macOS, where upstream's Intel-only Ishiiruka builds
+      for stable netplay and playback are still downloaded.
+    '';
+    homepage = "https://slippi.gg";
+    downloadPage = "https://github.com/project-slippi/slippi-launcher";
+    changelog = "https://github.com/project-slippi/slippi-launcher/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ mistyttm ];
+    teams = with lib.teams; [ gaming ];
+    mainProgram = "slippi-launcher";
+    platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+})
diff --git a/pkgs/by-name/sl/slippi-launcher/system-dolphin.patch b/pkgs/by-name/sl/slippi-launcher/system-dolphin.patch
new file mode 100644
index 000000000000..f530d727992a
--- /dev/null
+++ b/pkgs/by-name/sl/slippi-launcher/system-dolphin.patch
@@ -0,0 +1,206 @@
+diff --git a/src/dolphin/install/system_installation.ts b/src/dolphin/install/system_installation.ts
+new file mode 100644
+index 0000000..c16069e
+--- /dev/null
++++ b/src/dolphin/install/system_installation.ts
+@@ -0,0 +1,104 @@
++import { rm } from "node:fs/promises";
++
++import type { DolphinInstallation } from "../types";
++import { DolphinLaunchType } from "../types";
++import type { DolphinVersionResponse } from "./fetch_latest_version";
++import { IshiirukaDolphinInstallation } from "./ishiiruka_installation";
++import { MainlineDolphinInstallation } from "./mainline_installation";
++
++// Dolphins supplied by the system (e.g. a distribution package) instead of downloaded
++// by the launcher. Each one is enabled by a pair of environment variables:
++//
++//   SLIPPI_NETPLAY_DOLPHIN_{PATH,SYS_DIR}       Ishiiruka netplay (stable channel)
++//   SLIPPI_NETPLAY_BETA_DOLPHIN_{PATH,SYS_DIR}  mainline netplay (beta channel)
++//   SLIPPI_PLAYBACK_DOLPHIN_{PATH,SYS_DIR}      Ishiiruka playback (both channels)
++//
++// The launcher picks between them exactly as it picks downloads, following the user's
++// beta setting, but only manages their user folders: it never downloads, updates or
++// deletes the binaries. Unset variables leave that channel to the upstream downloader.
++
++// Must match NETPLAY_USER_DIR in the mainline Dolphin's Source/Core/Common/CommonPaths.h.
++const MAINLINE_BETA_SUFFIX = "-beta";
++
++type ValidateOptions = Parameters<DolphinInstallation["validate"]>[0];
++type DownloadAndInstallOptions = Parameters<DolphinInstallation["downloadAndInstall"]>[0];
++
++async function resetUserFolder(installation: DolphinInstallation, cleanInstall?: boolean) {
++  if (cleanInstall) {
++    await rm(installation.userFolder, { recursive: true, force: true });
++  } else {
++    await installation.clearCache();
++  }
++}
++
++class SystemMainlineDolphinInstallation extends MainlineDolphinInstallation {
++  constructor(
++    launchType: DolphinLaunchType,
++    private readonly executablePath: string,
++    private readonly systemSysFolder: string,
++  ) {
++    super(launchType, MAINLINE_BETA_SUFFIX);
++  }
++
++  get sysFolder(): string {
++    return this.systemSysFolder;
++  }
++
++  async findDolphinExecutable(): Promise<string> {
++    return this.executablePath;
++  }
++
++  async validate({ onComplete }: ValidateOptions): Promise<void> {
++    onComplete();
++  }
++
++  async downloadAndInstall({ onComplete, cleanInstall }: DownloadAndInstallOptions): Promise<void> {
++    await resetUserFolder(this, cleanInstall);
++    onComplete?.();
++  }
++}
++
++class SystemIshiirukaDolphinInstallation extends IshiirukaDolphinInstallation {
++  constructor(
++    launchType: DolphinLaunchType,
++    private readonly executablePath: string,
++    private readonly systemSysFolder: string,
++  ) {
++    super(launchType);
++  }
++
++  get sysFolder(): string {
++    return this.systemSysFolder;
++  }
++
++  async findDolphinExecutable(): Promise<string> {
++    return this.executablePath;
++  }
++
++  async validate({ onComplete }: ValidateOptions): Promise<void> {
++    onComplete();
++  }
++
++  async downloadAndInstall({ onComplete, cleanInstall }: DownloadAndInstallOptions): Promise<void> {
++    await resetUserFolder(this, cleanInstall);
++    onComplete?.();
++  }
++}
++
++function fromEnv(prefix: string): { executablePath: string; sysFolder: string } | undefined {
++  const executablePath = process.env[`${prefix}_PATH`];
++  const sysFolder = process.env[`${prefix}_SYS_DIR`];
++  if (!executablePath || !sysFolder) {
++    return undefined;
++  }
++  return { executablePath, sysFolder };
++}
++
++export function getSystemDolphin(launchType: DolphinLaunchType, useBeta: boolean): DolphinInstallation | undefined {
++  if (launchType === DolphinLaunchType.NETPLAY && useBeta) {
++    const env = fromEnv("SLIPPI_NETPLAY_BETA_DOLPHIN");
++    return env && new SystemMainlineDolphinInstallation(launchType, env.executablePath, env.sysFolder);
++  }
++  const env = fromEnv(launchType === DolphinLaunchType.NETPLAY ? "SLIPPI_NETPLAY_DOLPHIN" : "SLIPPI_PLAYBACK_DOLPHIN");
++  return env && new SystemIshiirukaDolphinInstallation(launchType, env.executablePath, env.sysFolder);
++}
+diff --git a/src/dolphin/manager.ts b/src/dolphin/manager.ts
+index fb8ded5..31dbf0c 100644
+--- a/src/dolphin/manager.ts
++++ b/src/dolphin/manager.ts
+@@ -12,6 +12,7 @@ import { fileExists } from "utils/file_exists";
+ import { type DolphinVersionResponse, fetchLatestVersion } from "./install/fetch_latest_version";
+ import { IshiirukaDolphinInstallation } from "./install/ishiiruka_installation";
+ import { MainlineDolphinInstallation } from "./install/mainline_installation";
++import { getSystemDolphin } from "./install/system_installation";
+ import { DolphinInstance, MacOsRosettaRequiredError, PlaybackDolphinInstance } from "./instance";
+ import type { DolphinEvent, DolphinInstallation, ReplayCommunication } from "./types";
+ import { DolphinErrorType, DolphinEventType, DolphinLaunchType } from "./types";
+@@ -47,6 +48,10 @@ export class DolphinManager {
+   }
+ 
+   getInstallation(launchType: DolphinLaunchType): DolphinInstallation {
++    const systemDolphin = getSystemDolphin(launchType, this.settingsManager.getUseDolphinBeta(launchType));
++    if (systemDolphin) {
++      return systemDolphin;
++    }
+     const { betaAvailable, promotedToStable } = this.betaFlags[launchType];
+     if (betaAvailable || promotedToStable) {
+       const betaSuffix = promotedToStable ? "" : "-beta";
+@@ -57,13 +62,8 @@ export class DolphinManager {
+ 
+   async installDolphin(dolphinType: DolphinLaunchType): Promise<void> {
+     const useBeta = this.settingsManager.getUseDolphinBeta(dolphinType);
+-    let dolphinDownloadInfo: DolphinVersionResponse | undefined = undefined;
+-    try {
+-      dolphinDownloadInfo = await fetchLatestVersion(dolphinType, useBeta);
+-      await this._updateDolphinFlags(dolphinDownloadInfo, dolphinType);
+-    } catch (err) {
+-      log.error(`Failed to fetch latest Dolphin version: ${err}`);
+-      this._onOffline(dolphinType);
++    const dolphinDownloadInfo = await this._fetchDownloadInfo(dolphinType, useBeta);
++    if (!dolphinDownloadInfo) {
+       return;
+     }
+ 
+@@ -249,13 +249,8 @@ export class DolphinManager {
+     }
+ 
+     const useBeta = this.settingsManager.getUseDolphinBeta(launchType);
+-    let dolphinDownloadInfo: DolphinVersionResponse | undefined = undefined;
+-    try {
+-      dolphinDownloadInfo = await fetchLatestVersion(launchType, useBeta);
+-      await this._updateDolphinFlags(dolphinDownloadInfo, launchType);
+-    } catch (err) {
+-      log.error(`Failed to fetch latest Dolphin version: ${err}`);
+-      this._onOffline(launchType);
++    const dolphinDownloadInfo = await this._fetchDownloadInfo(launchType, useBeta);
++    if (!dolphinDownloadInfo) {
+       return;
+     }
+     const installation = this.getInstallation(launchType);
+@@ -368,6 +363,25 @@ export class DolphinManager {
+     });
+   }
+ 
++  // A system-provided Dolphin is never updated, so skip the network round trip and beta/promotion handling.
++  private async _fetchDownloadInfo(
++    dolphinType: DolphinLaunchType,
++    useBeta: boolean,
++  ): Promise<DolphinVersionResponse | undefined> {
++    if (getSystemDolphin(dolphinType, useBeta)) {
++      return { version: "", downloadUrls: { darwin: "", linux: "", win32: "" } };
++    }
++    try {
++      const dolphinDownloadInfo = await fetchLatestVersion(dolphinType, useBeta);
++      await this._updateDolphinFlags(dolphinDownloadInfo, dolphinType);
++      return dolphinDownloadInfo;
++    } catch (err) {
++      log.error(`Failed to fetch latest Dolphin version: ${err}`);
++      this._onOffline(dolphinType);
++      return undefined;
++    }
++  }
++
+   // Run after fetchLatestVersion to update the necessary flags
+   private async _updateDolphinFlags(downloadInfo: DolphinVersionResponse, dolphinType: DolphinLaunchType) {
+     const isBeta = (downloadInfo.version as string).includes("-beta");
+diff --git a/src/main/setup.ts b/src/main/setup.ts
+index e678a9f..dfddb68 100644
+--- a/src/main/setup.ts
++++ b/src/main/setup.ts
+@@ -155,6 +155,10 @@ export default function setupMainIpc({
+   });
+ 
+   ipc_checkForUpdate.main!.handle(async () => {
++    // Set when the launcher is updated by a package manager instead of electron-updater.
++    if (process.env.SLIPPI_LAUNCHER_DISABLE_UPDATES) {
++      return { updateAvailable: false };
++    }
+     const result = await autoUpdater.checkForUpdatesAndNotify();
+     return { updateAvailable: result != null };
+   });
