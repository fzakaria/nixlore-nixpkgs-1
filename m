From: "dscottboggs" <dscottboggs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Element Desktop fails to load properly looking for i18n/strings/en-US.json
Date: Thu, 19 Oct 2023 08:10:25 +0000
Message-ID: <261997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261997
X-GitHub-Login: dscottboggs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Element Desktop launches, but the visible window shows nothing but plain black and a blinking cursor.

Error message when launched from terminal:
```console
$ element-desktop 
/home/scott/.config/Element exists: yes
/home/scott/.config/Riot exists: no
No update_base_url is defined: auto update is disabled
Fetching translation json for locale: en_EN
Changing application language to en-us
Fetching translation json for locale: en-us
Could not fetch translation json for locale: 'en-us' Error: Cannot find module './i18n/strings/en_US.json'
Require stack:
- /nix/store/jgxfnavklvp812c10d3q4cmgsqcifq9w-element-desktop-1.11.46/share/element/electron/lib/language-helper.js
- /nix/store/jgxfnavklvp812c10d3q4cmgsqcifq9w-element-desktop-1.11.46/share/element/electron/lib/tray.js
- /nix/store/jgxfnavklvp812c10d3q4cmgsqcifq9w-element-desktop-1.11.46/share/element/electron/lib/settings.js
- /nix/store/jgxfnavklvp812c10d3q4cmgsqcifq9w-element-desktop-1.11.46/share/element/electron/lib/ipc.js
- /nix/store/jgxfnavklvp812c10d3q4cmgsqcifq9w-element-desktop-1.11.46/share/element/electron/lib/electron-main.js
- /nix/store/8m746p072p7l0xy949wy1p2rqc1rnx7m-electron-26.3.0/lib/electron/resources/default_app.asar/main.js
- 
    at node:internal/modules/cjs/loader:1084:15
    at Function._resolveFilename (node:electron/js2c/browser_init:2:117500)
    at node:internal/modules/cjs/loader:929:27
    at Function._load (node:electron/js2c/asar_bundle:2:13327)
    at Module.require (node:internal/modules/cjs/loader:1150:19)
    at require (node:internal/modules/cjs/helpers:110:18)
    at AppLocalization.fetchTranslationJson (/nix/store/jgxfnavklvp812c10d3q4cmgsqcifq9w-element-desktop-1.11.46/share/element/electron/lib/language-helper.js:86:20)
    at /nix/store/jgxfnavklvp812c10d3q4cmgsqcifq9w-element-desktop-1.11.46/share/element/electron/lib/language-helper.js:99:39
    at Array.filter (<anonymous>)
    at AppLocalization.setAppLocale (/nix/store/jgxfnavklvp812c10d3q4cmgsqcifq9w-element-desktop-1.11.46/share/element/electron/lib/language-helper.js:98:39) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/jgxfnavklvp812c10d3q4cmgsqcifq9w-element-desktop-1.11.46/share/element/electron/lib/language-helper.js',
    '/nix/store/jgxfnavklvp812c10d3q4cmgsqcifq9w-element-desktop-1.11.46/share/element/electron/lib/tray.js',
    '/nix/store/jgxfnavklvp812c10d3q4cmgsqcifq9w-element-desktop-1.11.46/share/element/electron/lib/settings.js',
    '/nix/store/jgxfnavklvp812c10d3q4cmgsqcifq9w-element-desktop-1.11.46/share/element/electron/lib/ipc.js',
    '/nix/store/jgxfnavklvp812c10d3q4cmgsqcifq9w-element-desktop-1.11.46/share/element/electron/lib/electron-main.js',
    '/nix/store/8m746p072p7l0xy949wy1p2rqc1rnx7m-electron-26.3.0/lib/electron/resources/default_app.asar/main.js',
    undefined
  ]
}

```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch `element-desktop` from the command-line

### Expected behavior
Normal application behavior

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/7088510/7bc54538-1604-43cd-815e-10569d58f358)

### Additional context
This issue didn't occur before I updated (`nix-channel --update && nixos-rebuild --upgrade-all boot` and rebooted) yesterday, but now all installed versions of Element seem to have this issue?

Content from the `strings` dir:
```console
$ ls /nix/store/jgxfnavklvp812c10d3q4cmgsqcifq9w-element-desktop-1.11.46/share/element/electron/lib/i18n/strings
bg.json     el.json     en-us.json  et.json  fr.json  hu.json  it.json  lt.json  pt_BR.json  sq.json  uk.json       zh_Hant.json
cs.json     en_EN.json  eo.json     fa.json  gl.json  id.json  ja.json  nl.json  ru.json     sv.json  vi.json
de_DE.json  en.json     es.json     fi.json  he.json  is.json  lo.json  pl.json  sk.json     tr.json  zh_Hans.json
```
### Notify maintainers
@Ma27 @fadenb @mguentner @Ralith @dandellion @sumnerevans @NickCao

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.05 (Stoat), 23.05.4392.b5f8ec6be261`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(scott): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261997
