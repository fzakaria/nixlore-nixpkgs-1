From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make `fetchNpmDeps` recursively look into all `package-lock.json` files in a project's root directory?
Date: Sun, 16 Mar 2025 22:00:53 +0000
Message-ID: <390507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390507
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm trying to build `zotero` from [source](https://github.com/zotero/zotero). The [upstream instructions](https://www.zotero.org/support/dev/client_coding/building_the_desktop_app) seem not too complicated at first. However, going through the first steps, the Nix build fails in the build phase:
```
Executing npmBuildHook

> zotero@7.0.0 build
> node ./js-build/build.js

Success: [cleanup] 0 files processed [0.00ms]
[ln] translators
[ln] styles
[cp] test/tests/data/zotero-4.0.sqlite.zip
[ln] chrome/content/zotero/xpcom/translate/src
[ln] test/runtests.sh
[cp] test/tests/data/zotero_rdf.xml
[ln] test/resource/EventUtils.jsm
[ln] test/content/runtests.html
[cp] test/tests/data/wonderland_short.pdf
[ln] test/content/hyphenationTestContent.html
[ln] test/content/hyphenationTest.xhtml
[cp] test/tests/data/wonderland_short_watermarked_2.pdf
[ln] test/chrome.manifest
[ln] chrome/skin/default/zotero/zotero.svg
[cp] test/tests/data/wonderland_short_watermarked_1.pdf
[browserify] node_modules/chai-as-promised/lib/chai-as-promised.js
[ln] chrome/skin/default/zotero/zotero.css
[ln] chrome/skin/default/zotero/zotero-z-32px-australis.svg
[cp] test/tests/data/wonderland_long.pdf
[ln] chrome/skin/default/zotero/zotero-z-32px-australis-win.svg
[ln] chrome/skin/default/zotero/zotero-z-32px-australis-unix.svg
[cp] test/tests/data/translatorExportLegacy.js
[ln] chrome/skin/default/zotero/zotero-z-32px-australis-mac.svg
[ln] chrome/skin/default/zotero/zotero-new-z-16px.png
[ln] chrome/skin/default/zotero/z.svg
[cp] test/tests/data/translatorExport.js
[ln] chrome/skin/default/zotero/win/menu-radio.svg
[cp] test/tests/data/test.txt
[ln] chrome/skin/default/zotero/win/light/radio-selected-rest.svg
[ln] chrome/skin/default/zotero/win/light/radio-selected-hover.svg
[cp] test/tests/data/test.sqlite
[ln] chrome/skin/default/zotero/win/light/radio-selected-disabled.svg
[ln] chrome/skin/default/zotero/win/light/radio-selected-active.svg
[cp] test/tests/data/test.sh


Error: Error: Command failed: npm ci
npm warn deprecated rimraf@3.0.2: Rimraf versions prior to v4 are no longer supported
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/yaml/-/yaml-1.10.2.tgz failed: cache mode is 'only-if-cached' but no cached response is available.
npm error Log files were not written due to an error writing to the directory: /nix/store/aw6hc5czrhx1jdnk4s1knja2dp223n07-zotero-7.0.13-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

    at genericNodeError (node:internal/errors:983:15)
    at wrappedFn (node:internal/errors:537:14)
    at ChildProcess.exithandler (node:child_process:414:12)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at Socket.<anonymous> (node:internal/child_process:456:11)
    at Socket.emit (node:events:518:28)
    at Pipe.<anonymous> (node:net:351:12) {
  code: 1,
  killed: false,
  signal: null,
  cmd: 'npm ci',
  stdout: '',
  stderr: 'npm warn deprecated rimraf@3.0.2: Rimraf versions prior to v4 are no longer supported\n' +
    'npm error code ENOTCACHED\n' +
    "npm error request to https://registry.npmjs.org/yaml/-/yaml-1.10.2.tgz failed: cache mode is 'only-if-cached' but no cached response is available.\n" +
    'npm error Log files were not written due to an error writing to the directory: /nix/store/aw6hc5czrhx1jdnk4s1knja2dp223n07-zotero-7.0.13-npm-deps/_logs\n' +
    'npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal\n'
}
```
So it seems that one of the build scripts is running `npm ci` for me, and from some reason this `npm clean-install` fails to find some dependencies. This project has a lot of Git submodules, and some of them are nested recursively. Hence I wonder whether perhaps the `fetchNpmDeps` function is missing those.

My current WIP is available in [this branch of mine](https://github.com/doronbehar/nixpkgs/pull/new/WIP/zotero).

cc @lilyinstarlight .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390507
