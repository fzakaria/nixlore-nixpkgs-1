From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] theia-ide: init at 1.63.200
Date: Mon, 30 Jun 2025 15:19:01 +0000
Message-ID: <421273.c3019586611@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273#issuecomment-3019586611
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Progress Summary:

I think that most things are configured and successfully passing.
But I can't figure out how to provide module `../lib/backend/electron-main.js` for running `./theia-ide-electron-app`.

**Detailed error log**
```console
$ $out/lib/theia-ide/theia-ide-electron-app
A JavaScript error occurred in the main process
Uncaught Exception:
Error: Cannot find module '../lib/backend/electron-main.js'
Require stack:
- ..../nixpkgs/pkgs/by-name/th/theia-ide/outputs/out/lib/theia-ide/resources/app/scripts/theia-electron-main.js
-
    at Module._resolveFilename (node:internal/modules/cjs/loader:1232:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:129200)
    at Module._load (node:internal/modules/cjs/loader:1062:27)
    at c._load (node:electron/js2c/node_init:2:17950)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:227:24)
    at Module.require (node:internal/modules/cjs/loader:1318:12)
    at require (node:internal/modules/helpers:136:16)
    at Object.<anonymous> (..../nixpkgs/pkgs/by-name/th/theia-ide/outputs/out/lib/theia-ide/resources/app/scripts/theia-electron-main.js:11:1)
    at Module._compile (node:internal/modules/cjs/loader:1562:14)

```
The worst thing is, no web search is returning any related results either:
* why is there no lib directory in after doing electron build
* how to run a non asar artifact with electron
* how to run output of electron-builder lib/main.js
* ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
* Cannot find module '../lib/backend/electron-main.js'

Required:
- [ ] Tests:
    - [ ] automated upstream supplied
    - [ ] automated version check
    - [ ] manual runs of the main executable
- [x] 10\. `fixupPhase`: ELFs & libs: I think done
      shrinking normal RPATHs, `auto-patchelf` adding `/nix/store/` RPATHs
- [ ] 8\. `installPhase` i.e. to be used on the distribution
    - [ ] `desktopItems` program specifics
    - [ ] `makeWrapper`
    - [x] `desktopItems` nix code
    - [ ] copying (installing) artifact items: tried but not sure
- [x] 5\. `buildPhase`: the build scripts: I think done
- [x] 4\. `configurePhase`: yarn related stuff
- [x] 1\. `unpackPhase`: `fetchFromGitHub`

These phases reported from `nix log` via `/(?<=Running phase: ).+?$`

## Documentation & forum resources referred

MOST ALL FOLLOWING IS JUST DOCUMENTATION FOR EASY REFERENCE.

### Artifacts & Build process side

[`.desktop` file specs]: https://specifications.freedesktop.org/desktop-entry-spec/latest/recognized-keys.html "Recognized desktop entry keys | Desktop Entry Specification"
[qarmin/czkawka#1418]: https://github.com/qarmin/czkawka/issues/1418#issuecomment-3017278270 "Expand Keywords in .desktop file"
[NixOS/nixpkgs#104340]: https://github.com/NixOS/nixpkgs/issues/104340#issuecomment-1361616053 "$out/opt/ for bundled version of ffmpeg"
[electron-userland/electron-builder/#8687]: https://github.com/electron-userland/electron-builder/issues/8687#event-2396036031 "ENOENT electron.exe"

[theia-prerequisites]: https://github.com/eclipse-theia/theia/blob/ae5ba43d323ef7ec4d79ddb779a562356adf3757/doc/Developing.md?plain=1#L61-L75 "prerequisites: pkg-config, libx11, libxkbfile, libsecret"
[nixdoc-autopatchelf]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/doc/hooks/autopatchelf.section.md "nixpkgs/doc/hooks/autopatchelf.section.md"
[nixdoc-patch_in_adobe]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/pkgs/README.md?plain=1#L110 "adobe-reader patchelf RUNPATH & interpreter executables for runtime libs"
[_]: https://github.com/svanderburg/nix-patchtools/blob/6cc6fa4e0d8e1f24be155f6c60af34c8756c9828/examples/quake4demo.nix#L13 "demo of patchtools in original repo?"
[_]: https://ryantm.github.io/nixpkgs/hooks/autopatchelf/ "oldnixmanual: autoPatchelfHook | nixpkgs"
[_]: https://www.electron.build/#installation "electron-build: yarn recommended instead of npm"

[eclipse-theia/theia-ide#533]: https://github.com/eclipse-theia/theia-ide/issues/533#issue-3102738847 "buildcheck.gyp not found"
[nodejs/node-gyp#1133]: https://github.com/nodejs/node-gyp/issues/1133#issuecomment-1881581155 "node-gyp pulls headers from internet"

[electronjs-nodejs]: https://releases.electronjs.org/release/v30.1.2 "find correct corresponding version of node"
[_]: https://discourse.nixos.org/t/28097 "how-to-correctly-install-a-specific-version-of-node/"

[_]: <> "2025-05-28 00:35:37"
[_]: https://github.com/search?&type=code&q=repo%3Anixos/nixpkgs+language%3ANix+yarnBuildHook "nix-search"
[pkg-makeWrapper]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/pkgs/build-support/setup-hooks/make-wrapper.sh
[pkg-kando]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/pkgs/by-name/ka/kando/package.nix#L64-L65 "node headers NIX_CFLAGS_COMPILE"
[pkg-nodegyp]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/pkgs/by-name/no/node-gyp/package.nix#L30-L32 "npm_config_nodedir"
[pkg-youtubemusic]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/pkgs/applications/audio/youtube-music/default.nix#L66-L84 "pushd-popd postFixup.makeWrapper"
[pkg-marktext]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/pkgs/by-name/ma/marktext/package.nix#L50 "python3.withPackages, Postfetch patch apply, yarn build flags, configurePhase, badPlatforms, lib.platforms.unix"
[pkg-mqttxcli]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/pkgs/by-name/mq/mqttx-cli/package.nix#L39 "custom buildScript, lib.platforms.all"
[pkg-kuro]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/pkgs/by-name/ku/kuro/package.nix#L7 "electron.{dist,version}, installPhase, desktopItems"
[nixdoc-js_yarn]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/doc/languages-frameworks/javascript.section.md?plain=1#L568 "yarn package template"
[_]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/pkgs/applications/editors/vscode/vscodium.nix
[_]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/pkgs/applications/editors/vscode/generic.nix#L154 "pkg-vscodeGeneric"
[_]: https://github.com/davidsmorais/kuro/blob/1ec179308f0f50e198438d953c04bc7dc39ec3ef/release.nix#L6

[NixOS/nixpkgs#324246]: https://github.com/NixOS/nixpkgs/issues/324246 "Switch from `mkYarnPackage` to `yarn{Config,Build}Hook`."
[nixdev-pathinfo]: https://nix.dev/manual/nix/2.28/command-ref/new-cli/nix3-path-info.html "nix path-info - Nix 2.28.4 Reference Manual"

| sr.  | error / problem  | code / solution \[tried]  | link to reference(s)
| --  | --  | --  | --
|  ❓  | missing `backend/electron-main.js`[^backend]  |   | [NixOS/nixpkgs#104340], [pkg-makeWrapper], [pkg-youtubemusic]
| 14.  | missing resource/lib files [^icu_data] [^libffmpeg]  | copy whole dist/ to same dest  | `nix-build -A vscodium`
|   |   |   |
|   |   |   |
| 11.  | `ENOENT: ... electron` (bin* file)[^electron.exe] i.e. `node_modules/electron/` is incomplete  | `-c.electronDist=${electron.dist} -c.electronVersion=${electron.version}`  | [electron-userland/electron-builder/#8687], [pkg-kuro]
| 7.  | `gyp: buildcheck.gypi not found`  | `node buildcheck.js > buildcheck.gypi`  | [eclipse-theia/theia-ide#533]
| 18. / 4.  | node-gyp pulls headers from web  | `env.npm_config_nodedir`  | [pkg-nodegyp], [pkg-kando], [nodejs/node-gyp#1133]
| 2.  | can't call `yarn electron package:preview` using `yarnBuild{Script,Flags}`  | custom `buildScript`  | [pkg-mqttxcli] (also: `passthru.tests.version`)

[^backend]:  missing backend ...:  `Cannot find module '../lib/backend/electron-main.js'`
[^icu_data]:  icu data & resource_bundle.cc:  `ERROR:icu_util.cc(223)] Invalid file descriptor to ICU data received.`
`ERROR:resource_bundle.cc(1027)] Failed to load .../out/lib/chrome_100_percent.pak`
[^libffmpeg]: ffmpeg:  `error while loading shared libraries: libffmpeg.so: cannot open shared object file: No such file or directory`
[^electron.exe]:  node_module electron binary:  `ENOENT: no such file or directory, rename './dist/linux-unpacked/{electron -> theia-ide-electron-app}'`
 `ENOENT: node_modules/electron/dist/version` for `yarn electron build:prod`

| sr.  | situation  | resource(s)
| --  | --  | --
| 17.  | what to put in `keywords`?  | [`.desktop` file specs] as shared at [qarmin/czkawka#1418]
| 13.  | orientation to patching for libs?  | [nixdev-pathinfo] [^libpaths], [nixdoc-autopatchelf], [nixdoc-patch_in_adobe], [theia-prerequisites]
| 5.  | `python3.withPackages` distutils  | [pkg-marktext]
| 3.  | corresponding version of `nodejs`?  | [electronjs-nodejs]
| 1.  | some example?  | [pkg-kuro]: `yarnBuildScript` `electron.{dist,version}` `env.ELECTRON_SKIP_BINARY_DOWNLOAD` `installPhase` `desktopItems`
| 0.  | template?  | [nixdoc-js_yarn] i.e. use `yarn*Hooks` [rather than `mkYarnPackage`][NixOS/nixpkgs#324246]

[^libpaths]: confirm specified libs by using `auto-patchelf --libs ...` with `nix path-info ./#`: Use bash features like command substitution, ~~parameter-~~/brace-expansion, printf to get space separated list of libs-paths
 <pre>`
MYLIBS="$(echo  xorg.lib{xcb,X{11,composite,damage,ext,fixes,randr}}  lib{drm,gbm,xkbcommon,xslt}  {nss,nspr,dbus,atk,cups.lib,gtk3,pango,cairo,expat,alsa-lib,pulseaudio,flac})"
LIBPATHS="$(printf "./#%s " $MYLIBS  | nix path-info --stdin)"
auto-patchelf --paths . --libs $(printf "%s/lib\n" $LIBPATHS)
\# echo $0
`</pre>

### Non artifact side

[_]: https://unix.stackexchange.com/717168/#717169 "How to package my software in nix or write my own package derivation for nixpkgs"
[noogle-pipe]: https://noogle.dev/f/lib/pipe "lib.pipe - Nix function reference"
[ytvid-WOw8MJYZjRI]: https://youtu.be/WOw8MJYZjRI?t=3m12s "VimJoyer's youtube video on nixl's pipe op"
[nixdev-ops]: https://nix.dev/manual/nix/2.28/language/operators#update "update Operators in nixl"
[nixdev-nixlang]: https://nix.dev/tutorials/nix-language.html#learn-more "Nix language - Requires context & conventions"
[nixdev-inherit]: https://nix.dev/tutorials/nix-language.html#inherit "inherit (electron.meta) platforms;"
[nixdev-repl]: https://nix.dev/tutorials/nix-language.html#interactive-evaluation "repl :p"
[oldnixmanual-mergeAttrsets]: https://ryantm.github.io/nixpkgs/functions/library/attrsets/#function-library-lib.attrsets.mergeAttrs "attrsets.mergeAttrs"

[NixOS/nixpkgs#416090]: https://github.com/NixOS/nixpkgs/pull/416090#discussion_r2143089566 "use tag, not rev:  fetchFromGitHub.{rev -> tag}"
[NixOS/nix#806]: https://github.com/NixOS/nix/issues/806#issuecomment-475191490 "use SRI hashes everywhere"
[NixOS/nixpkgs#310373]: https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-2105243501 "repo = pname is anti-pattern"
[_]: https://duckduckgo.com/?q=pre+post+phase+nix+override+custom+githuc&ia=web "pre post phase nix override custom githuc"

[nixdoc-stdenv]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/doc/stdenv/stdenv.chapter.md?plain=1#L531-L533 "genericBuild & pre/post<Phase> hooks"
[nixdoc-prepostphase]: https://github.com/NixOS/nixpkgs/blob/f88e1c39e9839875283eb2f9ba58403333e1b23b/doc/stdenv/stdenv.chapter.md?plain=1#L529C327-L529C515 "Use pre/post<Phase> hooks to avoid oversights"
[pkg-arduino]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/pkgs/by-name/ar/arduino-ide/package.nix#L3-L14 "Use pkgs.fetchurl.hash for SRI hashes"
[_]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/doc/languages-frameworks/javascript.section.md?plain=1#L635 "nixdoc-yarnInstallHook: was referred for libffmpeg"
[nixdoc-alias]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/doc/languages-frameworks/javascript.section.md?plain=1#L793-L806 "alias nodejs to pinned version"

[NixOS/nixpkgs#387072]: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2712897071 "list of handy prs"
[nixdev-bestprac]: https://nix.dev/guides/best-practices.html#with-scopes "Best practices — nix.dev documentation"
[_]: https://github.com/NixOS/nixpkgs/issues/340107#issuecomment-2334212019 "package variations are contained in all-packages.nix"

| sr.  | point / snippet / observation  | reference(s)
| --  | --  | --
| 26.  | it seems that in the bash scripts in custom phases,
 `$pname` is referring to the env variable (run-time) while
 `${pname}` is referring to `pname` (nix eval-time)  | judging by syntax highlighting of `jnoortheen.nix-ide`
| 21.  | document the context in nix code
 it is _hard_ to understand otherwise.  | [nixdev-nixlang]
| 19.  | use `tag`, not `rev` when referirng to version tag in `fetchFromGitHub`  | [NixOS/nixpkgs#416090]
| 16.  | `[pkgs.lib.pipe][noogle-pipe]` is nice too
 prepend `:p` in [nix repl][nixdev-repl]  | yt-vid:  [pipes in nix lang][ytvid-WOw8MJYZjRI]
| 15.  | `attrsets [//][nixdev-ops] attrsets` operator to update  | [merge the attrsets][oldnixmanual-mergeAttrsets]
| 12.  | `runPhase {unpack\|configure\|build\|install\|dist\|...}Phase` and `genericBuild`  | [nixdoc-stdenv]
| 10.  | _Irrelevant now_ ~~Use SRI hashes~~  | ~~[pkg-arduino], [NixOS/nix#806]~~
| 9.  | `inherit [(variable)] attribute [attributes...]`  | [nixdev-inherit]
| 8.  | explicitly pin the major version in module inputs, then alias generic name to it  | [nixdoc-alias]
| 6.  | Some common dos/donts
 ✴ `repo = pname` is an [anti-pattern][NixOS/nixpkgs#310373]
 ✴ `pre/post{Phase}` hooks while [overriding a {Phase}][nixdoc-prepostphase]
 ✴ keep [balancely tight scope][nixdev-bestprac] `with ...; ...`  | [NixOS/nixpkgs#387072]
 by @ Sigmanificient

### Guidelines

[_]: https://github.com/NixOS/nixpkgs/blob/f88e1c39e9839875283eb2f9ba58403333e1b23b/CONTRIBUTING.md ""
[nixguide-practical]: https://github.com/NixOS/nixpkgs/blob/f88e1c39e9839875283eb2f9ba58403333e1b23b/CONTRIBUTING.md#practical-contributing-advice "parctical"
[nixguide-fmt]: https://github.com/NixOS/nixpkgs/blob/f88e1c39e9839875283eb2f9ba58403333e1b23b/CONTRIBUTING.md?plain=1#L554-L561 "formatted"
[nixguide-conv]: https://github.com/NixOS/nixpkgs/blob/f88e1c39e9839875283eb2f9ba58403333e1b23b/CONTRIBUTING.md#conventions "conventions"
[nixguide-pr_template]: https://github.com/NixOS/nixpkgs/blob/f88e1c39e9839875283eb2f9ba58403333e1b23b/CONTRIBUTING.md#pull-request-template "pr template"
[nixguide-pkgs_rme]: https://github.com/NixOS/nixpkgs/blob/f88e1c39e9839875283eb2f9ba58403333e1b23b/pkgs/README.md#package-tests "continue reading from tests, updates"

[_]: https://github.com/NixOS/nixpkgs/blob/f88e1c39e9839875283eb2f9ba58403333e1b23b/doc/stdenv/passthru.chapter.md "nixdoc-passthru"
[nixdoc-meta]: https://github.com/NixOS/nixpkgs/blob/f88e1c39e9839875283eb2f9ba58403333e1b23b/doc/stdenv/meta.chapter.md#source-provenance-sec-meta-sourceprovenance
[commonmark]: https://commonmark.org/ "CommonMark"

[_]: https://github.com/NixOS/nixpkgs/blob/382009d711a80a4d6d83752b22b652a51888dcea/pkgs/by-name/au/auto-patchelf/package.nix#L23 "substituteInPlace --replace-fail"
[_]: https://search.nixos.org/packages?&show=auto-patchelf&query=patchelf "NixOS Search - Packages - patchelf"
[_]: https://github.com/NixOS/patchelf "NixOS/patchelf: A small utility to modify the dynamic linker and RPATH of ELF executables"

| sr.  | reference(s)  | status  | notes
| --  | --  | --  | --
| *  | [nixguide-practical]  | ❕  |
| *  | [nixguide-pr_template]  | ❕  |
| *  | [nixguide-conv]  | 💡✅  | 💡 new pkgs are ok to backport
 💡 `nix develop` can set auto-formatting with `treefmt`
 ✅ meets conventions
| *  | [nixguide-pkgs_rme]  | ❕❓✅   | ❕ pending tests, updates
 ❓ how to install the custom package declaratively without `nix-env`?
 ✅ meets conventions
| *  | [nixdoc-meta]  | ❓💡✅  | ❓ how to preview result of the meta?
 💡 `sourceProvenance`: build's source type
 💡 `mainProgram`: used by `nix run`
 💡 `longDescription`: write in [commonmark]
 ✅ meets conventions

### Development

| sr.  | notes
| --  | --
| 25.  | `nix log <drv-path>` and `nix path-info ./#<pkg-attr>` are really good friend.  no need to rerun `nix build` again just to see the logs, just save it's path (shown for failed build, retrievable with `path-info` for successful build).  my `nix-collect-garbage` is off, so no worries of loosing these.
|   |
|   |
| 24.b  | the `env.$out` for a package is defined relative to path of activating dev-shell, so only at `...th/theia-ide/` do `nix develop ./#theia-ide`, then proceed to `pushd source` & subsequent building commands.
|   |
| 24.a  | the usage for `pkgs.treefmt` is defined at the root derivation (i.e. don't specify other attrs), so `nix develop --command <editor-command>`.
|   |
|   |
| 23.b  | using the nixpkgs root level flake gives various benefits, like abiltiy to freely inspect (`result/`, `outputs/`) and use (`nix path-info`) other packages in current environment with `./#<pkgname>` (flake syntax), hence staying identical to the packaging environment.
|   |
| 23.a  | none works among the [3 ways to format][nixguide-fmt] when using a custom default / flake.  so don't use custom ones.  though, the reason to use these was 22b.
|   |
|   |
| 22.b  | earlier due to this massive size, i got afraid of using the root `nixpkgs/flake.nix` as it 'copying nixpkgs to store'.  but on the fresh clone, that was not a worry.  i knew that copying probably `leaveDotGit`, but i avoided the risk earlier.
|   |
| 22.a  | `.git/` got HUGE (~4.7 GiBs, ~6.8M objects), probably as the clone tracked all ~200 upstream branches.   & `lazygit` couldn't function properly.  now that i had already pushed the `theia-ide` branch to `origin`, i could freely create a new fresh clone tracking only single branches of both `upstream` and `origin`.  its `.git/` is just 61.4MiB with just ~82K objects.

## Artifcats referred

Details of directory tree of `./result` on `nix-build -A vscodium`
```console
$ lsd -1L --tree --depth 4 --icon never --classify ./result
result/
├── bin/
│   ├── .codium-wrapped*
│   └── codium*
├── lib/
│   └── vscode/
│       ├── chrome-sandbox*
│       ├── chrome_100_percent.pak
│       ├── chrome_200_percent.pak
│       ├── chrome_crashpad_handler*
│       ├── codium*
│       ├── icudtl.dat
│       ├── libEGL.so*
│       ├── libffmpeg.so*
│       ├── libGLESv2.so*
│       ├── libvk_swiftshader.so*
│       ├── libvulkan.so.1*
│       ├── LICENSES.chromium.html
│       ├── resources.pak
│       ├── snapshot_blob.bin
│       ├── v8_context_snapshot.bin
│       ├── vk_swiftshader_icd.json
│       ├── bin/
│       │   ├── codium*
│       │   └── codium-tunnel*
│       ├── locales/
│       │   ├── af.pak
│       │   ├── ...
│       │   ...
│       │   │
│       │   └── zh-TW.pak
│       └── resources/
│           ├── app/
│           └── completions/
└── share/
    ├── applications/
    │   ├── codium-url-handler.desktop
    │   └── codium.desktop
    └── pixmaps/
        └── vscodium.png
```
vscodium's desktopItems for reference (via `nix-build -A vscodium`)
```ini
[Desktop Entry]
; Actions=new-empty-window
Categories=Utility;TextEditor;Development;IDE
Comment=Code Editing. Redefined.
; Exec=codium --open-url %U
; Exec=codium %F
GenericName=Text Editor
Icon=vscodium
Keywords=vscode
; MimeType=x-scheme-handler/vscodium
; Name=VSCodium - URL Handler
; NoDisplay=true
; Name=VSCodium
StartupNotify=true
StartupWMClass=vscodium
Type=Application
Version=1.4

[Desktop Action new-empty-window]
Exec=codium --new-window %F
Icon=vscodium
Name=New Empty Window

```
## Footnotes
