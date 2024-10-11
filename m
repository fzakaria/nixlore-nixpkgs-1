From: "hemeroc" <hemeroc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some packages do not work (cannot be installed/used/unpacked) on MacOS 15 Sequoia
Date: Fri, 11 Oct 2024 07:51:32 +0000
Message-ID: <347868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347868
X-GitHub-Login: hemeroc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Package `slack` does not work (cannot be installed/used/unpacked) on MacOS 15 Sequoia `aarch64-darwin`.

**_Edit:_** Some packages do not work (cannot be installed/used/unpacked) on MacOS 15 Sequoia `aarch64-darwin`.
For the sake of simplicity I will showcase it with Slack but other people seem to have similar problems with other packages.
- It happens as well with `keka` for me.
- It seems to happen with `iterm2` for @Ch4s3r.

### Steps To Reproduce
Steps to reproduce the behavior:

```
❯ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p slack
this derivation will be built:
  /nix/store/dmqcicahi0rzcxbirizrmifnybyxc9l4-slack-4.39.95.drv
building '/nix/store/dmqcicahi0rzcxbirizrmifnybyxc9l4-slack-4.39.95.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/l7cg4xwblydxw5zs0q4yw9q33cnnabrz-Slack-4.39.95-macOS.dmg
source root is Slack.app
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
mkdir: cannot create directory '/nix/store/r8fs4dyh6752ppjvv8qhpa7j6z7rb2zx-slack-4.39.95/Applications/Slack.app': Operation not permitted
error: builder for '/nix/store/dmqcicahi0rzcxbirizrmifnybyxc9l4-slack-4.39.95.drv' failed with exit code 1;
       last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/l7cg4xwblydxw5zs0q4yw9q33cnnabrz-Slack-4.39.95-macOS.dmg
       > source root is Slack.app
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > mkdir: cannot create directory '/nix/store/r8fs4dyh6752ppjvv8qhpa7j6z7rb2zx-slack-4.39.95/Applications/Slack.app': Operation not permitted
       For full logs, run 'nix log /nix/store/dmqcicahi0rzcxbirizrmifnybyxc9l4-slack-4.39.95.drv'.
```

### Expected behavior
Slack works on MacOS 15 Sequoia

### Additional context
Might be related to the changed order in `PATH`

For full logs, run 'nix log /nix/store/dmqcicahi0rzcxbirizrmifnybyxc9l4-slack-4.39.95.drv'
```
❯ nix log /nix/store/dmqcicahi0rzcxbirizrmifnybyxc9l4-slack-4.39.95.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/dmqcicahi0rzcxbirizrmifnybyxc9l4-slack-4.39.95.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/l7cg4xwblydxw5zs0q4yw9q33cnnabrz-Slack-4.39.95-macOS.dmg
source root is Slack.app
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
mkdir: cannot create directory '/nix/store/r8fs4dyh6752ppjvv8qhpa7j6z7rb2zx-slack-4.39.95/Applications/Slack.app': Operation not permitted
```

### Notify maintainers

- slack
  - @mmahut 
  - @teutat3s
- iterm2
  - @steinybot 
  - @tricktron 
- keka
  - @emilytrau 
  - @Enzime 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347868
