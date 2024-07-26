From: "TheAwesome98-Real" <TheAwesome98-Real@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prismlauncher: 1.20.5+ of minecraft (java 21) cannot locate libpipewire-0.3.so.0 (openal)
Date: Fri, 26 Jul 2024 11:49:35 +0000
Message-ID: <330154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330154
X-GitHub-Login: TheAwesome98-Real
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when launching 1.20.5+ versions of minecraft (these use java 21), soundsystem cannot load because openal cannot find libpipewire-0.3.so.0

### Steps To Reproduce
Steps to reproduce the behavior:
1. create an instance of the latest version of minecraft (i used 1.21 with quilt)
2. go to instance settings and add the env vars `ALSOFT_LOGLEVEL=3` and `ALSOFT_LOGFILE=/tmp/openal.log` (this is used for later debugging, it's not part of the issue)
3. launch the game until you see the title screen, then quit
4. search through the logs - you will eventually find an openal exception, with not much information
5. open /tmp/openal.log - it will fail to load several .so files, one of which is libpipewire-0.3.so.0

### Expected behavior
openal should be able to open the .so files it mentions it cannot open

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
it also fails to load narrator, which i seem to remember it being able to do before, also because of .so files it cannot locate. i also updated from 23.11 to 24.05. i'm not 100% confident with nix, but there could be some leftover things in the /nix folder causing this? the paths it was looking for seem real

### Notify maintainers
haven't made an issue here so apologies if these are the wrong people
@Minion3665
@Scrumplex 
@getchoo

### Metadata

```console
[lily@dawn:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.40, NixOS, 24.05 (Uakari), 24.05.2933.c716603a63ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330154
