From: "hans-chrstn" <hans-chrstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steamtinkerlaunch: modWine fails due to missing setInternalProtonVars and DNPROTON detection broken
Date: Fri, 11 Jul 2025 08:09:00 +0000
Message-ID: <424257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424257
X-GitHub-Login: hans-chrstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The current steamtinkerlaunch package 12.12-unstable-2025-06-02 from nixpkgs fails to install MO2 through the STL menu. Additionally, modWine seem to default to none, not really sure if this is intended.
I verified that i had wine and winetricks installed. I also tested it on a different game just in case it was an installation issue

### Steps to reproduce

1. install steamtinkerlaunch in systemPackages or as a steam extra compat
2. launch steam game with the following launch options: steamtinkerlaunch %command%
3. install Mod Organizer 2 through the menu

### Expected behaviour

launch MO2 normally

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/iq2j8a39k7v0j1y4k999qsil7758yjak-steamtinkerlaunch-12.12-unstable-2025-06-02/bin/steamtinkerlaunch: line 19607: setInternalProtonVars: command not found
Fri Jul 11 03:23:32 AM EDT 2025 SKIP - setModWine - No download URL found for requested 'none' - skipping
Fri Jul 11 03:23:32 AM EDT 2025 ERROR - setModWine - DNPROTON was not found - can't continue
Fri Jul 11 03:23:32 AM EDT 2025 SKIP - setModWine - No download URL found for requested 'none' - skipping
Fri Jul 11 03:23:32 AM EDT 2025 ERROR - setModWine - DNPROTON was not found - can't continue
Fri Jul 11 03:23:32 AM EDT 2025 INFO - startMO2 - Starting '/home/hans/.local/share/Steam/steamapps/compatdata/1716740/pfx/drive_c/Modding/MO2/ModOrganizer.exe'
Fri Jul 11 03:23:32 AM EDT 2025 INFO - startMO2 - WINEDEBUG="-all" WINEPREFIX="/home/hans/.local/share/Steam/steamapps/compatdata/1716740/pfx" "" "/home/hans/.local/share/Steam/steamapps/compatdata/1716740/pfx/drive_c/Modding/MO2/ModOrganizer.exe"
/nix/store/iq2j8a39k7v0j1y4k999qsil7758yjak-steamtinkerlaunch-12.12-unstable-2025-06-02/bin/steamtinkerlaunch: line 17926: : command not found
a/nix/store/iq2j8a39k7v0j1y4k999qsil7758yjak-steamtinkerlaunch-12.12-unstable-2025-06-02/bin/steamtinkerlaunch: line 19607: setInternalProtonVars: command not found
Could not find toolmanifest.vdf for Proton version 'none' at path '.'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.36, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@urandom2 
@surfaceflinger 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424257
