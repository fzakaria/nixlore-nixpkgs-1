From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: corefonts on macOS
Date: Sat, 04 Nov 2023 11:30:59 +0000
Message-ID: <265444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265444
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. On macOS: `nix-build '<nixpkgs>' --arg config '{ allowUnfree = true; }' -A corefonts`

### Build log
```
(truncated, more of the same above)

All done, no errors.
Extracting cabinet: /nix/store/plz8b5y07zvv899fq0rhvs2iknsy586f-verdan32.exe
  extracting fontinst.exe
  extracting fontinst.inf
  extracting verdanab.ttf
  extracting verdanai.ttf
  extracting verdanaz.ttf
  extracting verdana.ttf

All done, no errors.
Extracting cabinet: /nix/store/ih1sfaibw7lcqanlds1gzmqk4r4a43wn-wd97vwr32.exe
  extracting wviewer.inf
  extracting license.txt
  extracting setup.exe
  extracting setup.ini
  extracting setup.lst
  extracting viewer1.cab
  extracting setup.tdf

All done, no errors.
Extracting cabinet: viewer1.cab
  extracting acmsetup.exe
  extracting acmsetup.hlp
  extracting mssetup.dll
  extracting viewer.dll
  extracting acmereg.dll
  extracting wviewer.stf
  extracting hlink.dll
  extracting hlinkprx.dll
  extracting docobj.dll
  extracting msv7enu.dll
  extracting mso97v.dll
  extracting msorfs.dll
  extracting readme.doc
  extracting t2embed.dll
  extracting urlmon.dll
  extracting riched20.dll
  extracting wininet.dll
  extracting wordview.exe
  extracting wwint32v.dll
  extracting tahoma.ttf
  extracting install.txt
  extracting npdoc.dll
  extracting oleplug.dll
  extracting oleplug.ini
  extracting errormsg.dll

All done, no errors.
mv: 'arial.ttf' and 'Arial.ttf' are the same file
```
### Additional context

Since #181874, this fails on macOS due to case-insensitivity (#2415).
The offending PR had no description, no reviews and no reports of tests on any platform. It was merged by the author four days after it was opened.

### Notify maintainers

@SuperSandro2000

## Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.0.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265444
