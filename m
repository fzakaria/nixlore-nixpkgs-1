From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gamescope: Does not work with lutris
Date: Fri, 01 Mar 2024 17:06:04 +0000
Message-ID: <292620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292620
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to use gamescope from inside lutris (`Configure` -> `System options` -> `Enable Gamescope`), the game will simply not start.

### Steps To Reproduce
Lutris isn't providing any gamescope logs, so I tried to run it manually from inside the fshenv via the built-in terminal (`Open Bash terminal`):
```bash
gamescope -f -- \
  gamemoderun \
    ~/.local/share/lutris/runners/wine/wine-ge-8-26-x86_64/bin/wine \
    ~/Games/foo/bar.exe
```
And I got this error:
```bash
failed to inherit capabilities: Operation not permitted
```
This is my gamescope & gamemode config:
```nix
programs = {
  gamescope = {
    enable = true; 
    capSysNice = true;
  };
  gamemode = {
    enable = true;
    enableRenice = true;
  };
};
```
### Expected behavior
Games in Lutris should be able to run with gamescope.

### Notify maintainers

@kira-bruneau @nrdxp @Madouura

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 24.05 (Uakari), 24.05.20240226.13aff9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/1gpgihsi21bni03hy6i5ccw9lfrhnbqi-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292620
