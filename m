From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 17:57:17 +0000
Message-ID: <355785.c2479615681@nixpkgs.nixlore.dev>
In-Reply-To: <355785@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#issuecomment-2479615681
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The following patch allows me to start the application without needing a setup script at all.
>
> When running outside of systemd, all you need is to set `PV_CONFIG_FOLDER` and `CACHE_DIRECTORY` (which is otherwise set by systemd) to make it run.
>
> On my machine, generating thumbnails and such failed because montage was reporting that it was unable to read an unset font. Seems like a bug in montage/imagemagick but I am not sure.
>
> ![screenshot showing that it's working](https://camo.githubusercontent.com/700d75f42b87c04ae6a0c4c168070965df8c6f652209556749ef110d4cadce89/68747470733a2f2f736372756d706c65782e726f636b732f696d672f313733313639323736355f6a616864374c2e706e67)
>
> ```diff
> diff --git a/nixos/modules/services/web-apps/porn-vault/default.nix b/nixos/modules/services/web-apps/porn-vault/default.nix
> index 672e8a81ce60..7418f4f0edc3 100644
> --- a/nixos/modules/services/web-apps/porn-vault/default.nix
> +++ b/nixos/modules/services/web-apps/porn-vault/default.nix
> @@ -233,6 +233,7 @@ in
>        };
>        serviceConfig = {
>          ExecStart = getExe cfg.package;
> +        CacheDirectory = "porn-vault";
>          # Hardening options
>          CapabilityBoundingSet = [ "CAP_SYS_NICE" ];
>          AmbientCapabilities = [ "CAP_SYS_NICE" ];
> diff --git a/pkgs/by-name/po/porn-vault/allow-use-of-systemd-temp-path.patch b/pkgs/by-name/po/porn-vault/allow-use-of-systemd-temp-path.patch
> new file mode 100644
> index 000000000000..0b22577cce38
> --- /dev/null
> +++ b/pkgs/by-name/po/porn-vault/allow-use-of-systemd-temp-path.patch
> @@ -0,0 +1,109 @@
> +diff --git a/server/binaries/ffmpeg.ts b/server/binaries/ffmpeg.ts
> +index abb4de4f..cdcc0a02 100644
> +--- a/server/binaries/ffmpeg.ts
> ++++ b/server/binaries/ffmpeg.ts
> +@@ -8,6 +8,7 @@ import { getConfig } from "../config";
> + import { mkdirpAsync, rimrafAsync, statAsync } from "../utils/fs/async";
> + import { formatMessage, handleError, logger } from "../utils/logger";
> + import { generateTimestampsAtIntervals } from "../utils/misc";
> ++import { tempPath } from "server/utils/path";
> + 
> + export async function takeScreenshot(
> +   inPath: string,
> +@@ -112,7 +113,7 @@ export async function generatePreview(
> + ): Promise<void> {
> +   logger.debug(`Creating 100 small previews for ${sceneId}.`);
> + 
> +-  const tmpFolder = resolve("tmp", "preview", sceneId);
> ++  const tmpFolder = resolve(tempPath, "preview", sceneId);
> + 
> +   const timestamps = generateTimestampsAtIntervals(PREVIEW_COUNT, durationSecs * 1000, {
> +     startPercentage: 2,
> +diff --git a/server/database/index.ts b/server/database/index.ts
> +index 80ff6432..c6feb11d 100755
> +--- a/server/database/index.ts
> ++++ b/server/database/index.ts
> +@@ -15,7 +15,7 @@ import Studio from "../types/studio";
> + import SceneView from "../types/watch";
> + import { mkdirpSync } from "../utils/fs/async";
> + import { logger } from "../utils/logger";
> +-import { libraryPath } from "../utils/path";
> ++import { libraryPath, tempPath } from "../utils/path";
> + import { Izzy } from "./internal";
> + 
> + export function formatCollectionName(name: string) {
> +@@ -261,11 +261,11 @@ export async function loadStore<T extends { _id: string }>(
> + }
> + 
> + export async function loadStores(): Promise<void> {
> +-  if (!existsSync("tmp")) {
> +-    logger.info("Creating temporary directory 'tmp'");
> +-    mkdirpSync("tmp/");
> ++  if (!existsSync(tempPath)) {
> ++    logger.info(`Creating temporary directory '${tempPath}'`);
> ++    mkdirpSync(tempPath);
> +   } else {
> +-    logger.debug("Temporary directory 'tmp' already exists");
> ++    logger.debug(`Temporary directory '${tempPath}' already exists`);
> +   }
> + 
> +   const crossReferencePath = libraryPath("cross_references.db");
> +diff --git a/server/graphql/mutations/image.ts b/server/graphql/mutations/image.ts
> +index 6554f145..a7853eea 100644
> +--- a/server/graphql/mutations/image.ts
> ++++ b/server/graphql/mutations/image.ts
> +@@ -20,7 +20,7 @@ import Studio from "../../types/studio";
> + import { mapAsync } from "../../utils/async";
> + import { copyFileAsync, statAsync, unlinkAsync } from "../../utils/fs/async";
> + import { logger } from "../../utils/logger";
> +-import { getFolderPartition, libraryPath } from "../../utils/path";
> ++import { getFolderPartition, libraryPath, tempPath } from "../../utils/path";
> + import { getExtension, normalizeName } from "../../utils/string";
> + import { Dictionary, isBoolean, isNumber, isString } from "../../utils/types";
> + import { clearCaches } from "../datasources";
> +@@ -110,7 +110,7 @@ export default {
> + 
> +     const image = new Image(imageName);
> + 
> +-    const outPath = `tmp/${image._id}${ext}`;
> ++    const outPath = resolve(tempPath, `${image._id}${ext}`);
> + 
> +     logger.debug(`Getting file...`);
> + 
> +diff --git a/server/routes/scene.ts b/server/routes/scene.ts
> +index 601de160..fe8b8de5 100644
> +--- a/server/routes/scene.ts
> ++++ b/server/routes/scene.ts
> +@@ -16,7 +16,7 @@ import Scene from "../types/scene";
> + import { mkdirpAsync, readFileAsync, rimrafAsync } from "../utils/fs/async";
> + import { handleError, logger } from "../utils/logger";
> + import { generateTimestampsAtIntervals } from "../utils/misc";
> +-import { getFolderPartition, libraryPath } from "../utils/path";
> ++import { getFolderPartition, libraryPath, tempPath } from "../utils/path";
> + import { IMAGE_CACHE_CONTROL } from "./media";
> + 
> + /* function streamTranscode(
> +@@ -94,7 +94,7 @@ export async function attachScenePreviewGrid(scene: Scene): Promise<string | nul
> +     return null;
> +   }
> + 
> +-  const gridFolder = path.resolve("tmp", "grid");
> ++  const gridFolder = path.resolve(tempPath, "grid");
> +   const tmpFolder = path.resolve(gridFolder, "thumbs", randomUUID());
> +   await mkdirpAsync(tmpFolder);
> + 
> +diff --git a/server/utils/path.ts b/server/utils/path.ts
> +index 05619e93..64964de8 100644
> +--- a/server/utils/path.ts
> ++++ b/server/utils/path.ts
> +@@ -5,6 +5,7 @@ import { getConfig } from "../config";
> + import { mkdirpSync } from "./fs/async";
> + 
> + const configFolder = process.env.PV_CONFIG_FOLDER || process.cwd();
> ++export const tempPath = process.env.CACHE_DIRECTORY ?? "tmp";
> + 
> + export function libraryPath(str: string): string {
> +   return resolve(getConfig().persistence.libraryPath, "library", str);
> +-- 
> +2.47.0
> +
> diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
> index 520a4850f40c..68117be33e72 100644
> --- a/pkgs/by-name/po/porn-vault/package.nix
> +++ b/pkgs/by-name/po/porn-vault/package.nix
> @@ -10,6 +10,7 @@
>    imagemagick,
>    makeWrapper,
>    autoPatchelfHook,
> +  writeShellApplication,
>  }:
>  let
>    izzy = rustPlatform.buildRustPackage rec {
> @@ -62,21 +63,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      makeWrapper
>    ];
>  
> +  patches = [
> +    ./allow-use-of-systemd-temp-path.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace server/binaries/izzy.ts \
> +      --replace-fail 'chmodSync(izzyPath, "111");' ""
> +  '';
> +
>    buildPhase = ''
>      runHook preBuild
>  
>      pnpm build
> -    cat <<EOF > ./porn-vault-prestartup.sh
> -    #!/bin/sh
> -    cd "\$(mktemp -d)"
> -    for i in "$out"/share/porn-vault/*; do
> -      ln -s "\$i" .
> -    done
> -    [[ -z "\''${PV_CONFIG_FOLDER}" ]] || install -Dm111 ${lib.getExe izzy} "\$PV_CONFIG_FOLDER/izzy"
> -    echo "\$(pwd)"
> -    EOF
> -    echo 'exec ${nodejs}/bin/node ./dist/index.js' > ./porn-vault.sh
> -
>  
>      runHook postBuild
>    '';
> @@ -84,18 +83,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    installPhase = ''
>      runHook preInstall
>  
> -    install -Dm755 porn-vault.sh "$out/bin/porn-vault"
> -    install -Dm755 porn-vault-prestartup.sh "$out/share/porn-vault/porn-vault-prestartup.sh"
>      install -Dm644 package.json config.example.json remix.config.js -t $out/share/porn-vault
>      cp -R public dist build node_modules graphql locale -t $out/share/porn-vault
> -    install -Dm111 ${izzy}/bin/izzy "$out/share/porn-vault/izzy"
>  
>      runHook postInstall
>    '';
>  
> -  postFixup = ''
> -    wrapProgram "$out/bin/porn-vault" \
> -      --run "cd \$($out/share/porn-vault/porn-vault-prestartup.sh)" \
> +  preFixup = ''
> +    makeWrapper "${lib.getExe nodejs}" "$out/bin/porn-vault" \
> +      --chdir "$out/share/porn-vault" \
> +      --add-flags "dist/index.js" \
> +      --set-default IZZY_PATH "${lib.getExe izzy}" \
>        --prefix PATH : "${
>          lib.makeBinPath [
>            ffmpeg
> ```
Nice! Is that patch nix-dependant or is it something I could send to upstream on a PR?

I’m honestly quite hesitant on having the patches here, as that would mean I’d have to maintain them and probably have to update them every time a new PV version releases.
