From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: 3.181.23 -> 3.195.13
Date: Sun, 22 Dec 2024 17:41:42 +0000
Message-ID: <365265.c2558533176@nixpkgs.nixlore.dev>
In-Reply-To: <365265@nixpkgs.nixlore.dev>
References: <365265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365265#issuecomment-2558533176
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on `aarch64-linux` with:
```
Running phase: unpackPhase
unpacking source archive /nix/store/84xcxpv62ak3njl9jd9q24ik0b6x523b-standard-notes-3.195.13-linux-arm64.deb
source root is root
setting SOURCE_DATE_EPOCH to timestamp 1731261280 of file root/usr/share/doc/standard-notes/changelog.gz
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: installPhase
node:fs:573
  return binding.open(
                 ^

Error: ENOENT: no such file or directory, open '/nix/store/87qflxscgqbpa3vklzcwbk8aa3z49h21-standardnotes-3.195.13/share/standardnotes/app.asar.unpacked/node_modules/microtime/build>
    at Object.openSync (node:fs:573:18)
    at Object.readFileSync (node:fs:452:35)
    at module.exports.readFileSync (/nix/store/hnhcq58hs99sa55almqy3vc3c1w9vjxi-electron-asar-3.2.4/lib/node_modules/@electron/asar/lib/disk.js:110:17)
    at module.exports.extractAll (/nix/store/hnhcq58hs99sa55almqy3vc3c1w9vjxi-electron-asar-3.2.4/lib/node_modules/@electron/asar/lib/asar.js:204:28)
    at Command.<anonymous> (/nix/store/hnhcq58hs99sa55almqy3vc3c1w9vjxi-electron-asar-3.2.4/lib/node_modules/@electron/asar/bin/asar.js:72:10)
    at Command.listener [as _actionHandler] (/nix/store/hnhcq58hs99sa55almqy3vc3c1w9vjxi-electron-asar-3.2.4/lib/node_modules/@electron/asar/node_modules/commander/index.js:413:31)
    at Command._parseCommand (/nix/store/hnhcq58hs99sa55almqy3vc3c1w9vjxi-electron-asar-3.2.4/lib/node_modules/@electron/asar/node_modules/commander/index.js:914:14)
    at Command._dispatchSubcommand (/nix/store/hnhcq58hs99sa55almqy3vc3c1w9vjxi-electron-asar-3.2.4/lib/node_modules/@electron/asar/node_modules/commander/index.js:865:18)
    at Command._parseCommand (/nix/store/hnhcq58hs99sa55almqy3vc3c1w9vjxi-electron-asar-3.2.4/lib/node_modules/@electron/asar/node_modules/commander/index.js:882:12)
    at Command.parse (/nix/store/hnhcq58hs99sa55almqy3vc3c1w9vjxi-electron-asar-3.2.4/lib/node_modules/@electron/asar/node_modules/commander/index.js:717:10) {
  errno: -2,
  code: 'ENOENT',
  syscall: 'open',
  path: '/nix/store/87qflxscgqbpa3vklzcwbk8aa3z49h21-standardnotes-3.195.13/share/standardnotes/app.asar.unpacked/node_modules/microtime/build/node_gyp_bins/python3'
}

Node.js v20.18.1
```
