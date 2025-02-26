From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Potential buildNpmPackage bug
Date: Wed, 26 Feb 2025 10:58:44 +0000
Message-ID: <385221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385221
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to get https://github.com/NixOS/nixpkgs/pull/286471 up-to-date, and rebase it on the latest nixpkgs version. However, once I rebase the changes, I get the following error when trying to run the command.
```
node:internal/modules/cjs/loader:1228
  throw err;
  ^

Error: Cannot find module './build/lib/main.js'
Require stack:
- /nix/store/6kgb3rwascnb9ivcwcvcjh3hcwzf7d0l-appium-unwrapped-2.16.2/lib/node_modules/appium/packages/appium/index.js
    at Function._resolveFilename (node:internal/modules/cjs/loader:1225:15)
    at Function._load (node:internal/modules/cjs/loader:1055:27)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:220:24)
    at Module.require (node:internal/modules/cjs/loader:1311:12)
    at require (node:internal/modules/helpers:136:16)
    at Object.<anonymous> (/nix/store/6kgb3rwascnb9ivcwcvcjh3hcwzf7d0l-appium-unwrapped-2.16.2/lib/node_modules/appium/packages/appium/index.js:5:16)
    at Module._compile (node:internal/modules/cjs/loader:1554:14)
    at Object..js (node:internal/modules/cjs/loader:1706:10)
    at Module.load (node:internal/modules/cjs/loader:1289:32)
    at Function._load (node:internal/modules/cjs/loader:1108:12)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:220:24)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:170:5)
    at node:internal/main/run_main_module:36:49 {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/6kgb3rwascnb9ivcwcvcjh3hcwzf7d0l-appium-unwrapped-2.16.2/lib/node_modules/appium/packages/appium/index.js'
  ]
}

Node.js v22.14.0
```
I've tried to bisect to try and discover what change introduced this build failure, which had the following result.
```
2c944d20379397c96ff6af697aa04369c9f07dba is the first bad commit
commit 2c944d20379397c96ff6af697aa04369c9f07dba
Author: Mario Rodas <marsam@users.noreply.github.com>
Date:   Tue Mar 26 04:20:00 2024 +0000

    nodejs_20: 20.11.1 -> 20.12.0

    Changelog: https://github.com/nodejs/node/releases/tag/v20.12.0

 pkgs/development/web/nodejs/v20.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
bisect found first bad commit
eyjhb@jhbws01 ~/p/n/nixpkgs ((2c944d20)|BISECTING)> git bisect log
git bisect start
# status: waiting for both good and bad commits
# bad: [993400aeecf5ce185586dded2cebccebd628ec93] Merge #303049: stdenv: avoid setuid issues
git bisect bad 993400aeecf5ce185586dded2cebccebd628ec93
# status: waiting for good commit(s), bad commit known
# good: [fcea2b6260dd566c28c894b4207a5f2b56c2cba3] Merge pull request #291503 from r-ryantm/auto-update/brev-cli
git bisect good fcea2b6260dd566c28c894b4207a5f2b56c2cba3
# bad: [16e2dee55406db4200a90719de9aa54e8d7294ca] docker-compose: 2.32.4 -> 2.33.0 (#381480)
git bisect bad 16e2dee55406db4200a90719de9aa54e8d7294ca
# bad: [a1b8af36718149eb774f1f71e3fb709e2058f610] Merge pull request #336689 from r-ryantm/auto-update/lune
git bisect bad a1b8af36718149eb774f1f71e3fb709e2058f610
# bad: [6e526680c8990bc6f9ac324c2a30f3f46042035f] gitversion: add darwin and windows platforms (#311020)
git bisect bad 6e526680c8990bc6f9ac324c2a30f3f46042035f
# bad: [a1b8af36718149eb774f1f71e3fb709e2058f610] Merge pull request #336689 from r-ryantm/auto-update/lune
git bisect bad a1b8af36718149eb774f1f71e3fb709e2058f610
# bad: [6e526680c8990bc6f9ac324c2a30f3f46042035f] gitversion: add darwin and windows platforms (#311020)
git bisect bad 6e526680c8990bc6f9ac324c2a30f3f46042035f
# bad: [4e1544bf0d98d64b63bdd71b44ebd1f75fa373ae] Merge pull request #308134 from r-ryantm/auto-update/automatic-timezoned
git bisect bad 4e1544bf0d98d64b63bdd71b44ebd1f75fa373ae
# bad: [0faf57ff447dcd37bfd1b93eb43b3a433434f4d9] Merge pull request #305412 from r-ryantm/auto-update/python311Packages.std-uritemplate
git bisect bad 0faf57ff447dcd37bfd1b93eb43b3a433434f4d9
# bad: [0518f07b8e2cbc41b588add9cf8a41a3f7d0411d] gnome: add `jxl` thumbnails and wallpapers support
git bisect bad 0518f07b8e2cbc41b588add9cf8a41a3f7d0411d
# bad: [fa2007fea64a45416dd78afb54180805c6d2e4a0] Merge pull request #288841 from TomaSajt/inochi-session
git bisect bad fa2007fea64a45416dd78afb54180805c6d2e4a0
# bad: [5c24cf2f0a12ad855f444c30b2421d044120c66f] Merge pull request #303600 from r-ryantm/auto-update/python311Packages.mailchecker
git bisect bad 5c24cf2f0a12ad855f444c30b2421d044120c66f
# good: [30a106e1ce37126a1845c1ee4876f0a61b6a2cf1] Merge pull request #298128 from r-ryantm/auto-update/k9s
git bisect good 30a106e1ce37126a1845c1ee4876f0a61b6a2cf1
# good: [9a45e48de94e7826101e4fcebec8ecd9a7fa78a2] Merge pull request #301576 from r-ryantm/auto-update/bitcoind-abc
git bisect good 9a45e48de94e7826101e4fcebec8ecd9a7fa78a2
# good: [440fad154e7ad8712ce65d5c10f8ff170847488c] Merge pull request #303541 from fabaff/cwl-utils-bump
git bisect good 440fad154e7ad8712ce65d5c10f8ff170847488c
# good: [fe8339a00ddc8642ae7c9c91c3da6a52b9874e20] Merge pull request #304445 from r-ryantm/auto-update/mympd
git bisect good fe8339a00ddc8642ae7c9c91c3da6a52b9874e20
# good: [2180a762fbbff5769d857b6c57998717c82ee21d] Merge pull request #304450 from r-ryantm/auto-update/nco
git bisect good 2180a762fbbff5769d857b6c57998717c82ee21d
# good: [d28ff02762ddf7ac270f89b8f300de789ddb3dc6] Merge pull request #304926 from r-ryantm/auto-update/bun
git bisect good d28ff02762ddf7ac270f89b8f300de789ddb3dc6
# good: [9c3c1d04ea4eb3855e721fd3b63d985f59a3c4ef] Merge pull request #303815 from r-ryantm/auto-update/re-flex
git bisect good 9c3c1d04ea4eb3855e721fd3b63d985f59a3c4ef
# good: [5d8f1c0172f424647e34f4e8eecb73fda30836aa] Merge pull request #297805 from ambroisie/podgrab-user
git bisect good 5d8f1c0172f424647e34f4e8eecb73fda30836aa
# good: [bd4ae0e121d1316a236da923e7e46ebab1fbc2c5] Merge pull request #305140 from IogaMaster/hypridle
git bisect good bd4ae0e121d1316a236da923e7e46ebab1fbc2c5
# good: [b59946a5bae2e9db3f2924a41cc93b4f42d2bbb1] Merge pull request #305178 from r-ryantm/auto-update/gqrx
git bisect good b59946a5bae2e9db3f2924a41cc93b4f42d2bbb1
# good: [42a1b1c11a1902df1beed888874a73a08f2936d2] Merge pull request #305274 from drupol/bump/jan/0-4-11
git bisect good 42a1b1c11a1902df1beed888874a73a08f2936d2
# good: [9b76c3bff5999eb24918157eb8f5c41da0540545] doc: move note on configuring Nixpkgs in NixOS to the NixOS manual (#304307)
git bisect good 9b76c3bff5999eb24918157eb8f5c41da0540545
# bad: [739cfd4a6f2d4ca6a86304578ef5578cae8d1924] Merge #303527: staging-next 2024-04-12
git bisect bad 739cfd4a6f2d4ca6a86304578ef5578cae8d1924
# good: [6875763fab4c3da1d87599324f5412d3d34a3dac] Merge pull request #305302 from r-ryantm/auto-update/wiremock
git bisect good 6875763fab4c3da1d87599324f5412d3d34a3dac
# bad: [f7ae598e45441e83206c7a75a99dd7dd0a7e6a11] Merge pull request #300905 from teto/teto/fix-lua-setup-hook
git bisect bad f7ae598e45441e83206c7a75a99dd7dd0a7e6a11
# good: [1118661647cec194c691fbc52da9f06d5fe33df2] gnome-extensions-cli: relax packaging constraint
git bisect good 1118661647cec194c691fbc52da9f06d5fe33df2
# bad: [6d070b44ac028eaafa5252b5f8f60355b0810e9d] Merge pull request #297499 from seanybaggins/add-mingw-support-qt6-qtmultimedia-staging
git bisect bad 6d070b44ac028eaafa5252b5f8f60355b0810e9d
# bad: [a33a21e3839c953c8c2cecc6678d5e092fa6d966] Merge pull request #299495 from alyssais/npth-musl-test
git bisect bad a33a21e3839c953c8c2cecc6678d5e092fa6d966
# good: [1ef51b540c74f388608373627194bbae5efb2e17] Merge pull request #299321 from trofi/libsamplerate-update
git bisect good 1ef51b540c74f388608373627194bbae5efb2e17
# bad: [cf80157eed9bd37516498232cd9573d79478ab0e] Merge pull request #299009 from jopejoe1/ffmpeg/pkg-conf&nvidia
git bisect bad cf80157eed9bd37516498232cd9573d79478ab0e
# good: [887dd17f4543aae6b0bfe78f95f5313d02d00d01] ffmpeg: add comment about why tensorflow is disabled
git bisect good 887dd17f4543aae6b0bfe78f95f5313d02d00d01
# bad: [973d6ef64d334c1054344c1e45185a7a54ac25ce] Merge pull request #299327 from marsam/update-nodejs_20
git bisect bad 973d6ef64d334c1054344c1e45185a7a54ac25ce
# bad: [2c944d20379397c96ff6af697aa04369c9f07dba] nodejs_20: 20.11.1 -> 20.12.0
git bisect bad 2c944d20379397c96ff6af697aa04369c9f07dba
# first bad commit: [2c944d20379397c96ff6af697aa04369c9f07dba] nodejs_20: 20.11.1 -> 20.12.0
```
However, I'm uncertain if that is actually the case, as when I check the build artifacts, I can see that the build directories exists, but they just don't seem to be copied over. So instead I suspect that maybe some of the changes to the buildNpmPackage hooks have changed. Generally I'm unsure, and hoping for some help. Tagging @lelongg , as you made a fairly big change recently (not accusing you of breaking anything), and might have some insight into what I could try to do, to fix this build issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385221
