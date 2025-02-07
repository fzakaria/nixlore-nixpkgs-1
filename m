From: "neil-green-bloom" <neil-green-bloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tmuxplugin-resurrect-unstable
Date: Fri, 07 Feb 2025 20:00:53 +0000
Message-ID: <380180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380180
X-GitHub-Login: neil-green-bloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

The plugin is pulled in with this home manager config:
```
  programs.tmux = {
    enable = true;
    clock24 = true;
    mouse = true;
    plugins = with pkgs; [
      tmuxPlugins.resurrect
      tmuxPlugins.sensible
      {
        plugin = tmuxPlugins.continuum;
        extraConfig = ''
          # set -g @continuum-boot 'on'
          set -g @continuum-restore 'on'
          set -g @continuum-save-interval '1' # minutes
          set -s copy-command 'wl-copy'
        '';
      }
    ];
    prefix = "C-a";
  };
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/287964092

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/b1lslyrp352w12m41ik8yxx8zz1p0n45-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01
checking for references to /build/ in /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01...
patching script interpreter paths in /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/resurrect.tmux: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7>
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/tests/test_resurrect_save.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/s>
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/tests/test_resurrect_restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/ni>
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/scripts/save.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh>
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/scripts/check_tmux_version.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/>
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/scripts/restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118>
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/scripts/tmux_spinner.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/>
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/strategies/irb_default_strategy.sh: interpreter directive changed from "#!/usr/bin/env bash" to ">
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/strategies/nvim_session.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/sto>
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/strategies/vim_session.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/stor>
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/strategies/mosh-client_default_strategy.sh: interpreter directive changed from "#!/usr/bin/env ba>
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/save_command_strategies/pgrep.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/n>
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/save_command_strategies/gdb.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix>
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/save_command_strategies/ps.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/>
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/save_command_strategies/linux_procfs.sh: interpreter directive changed from "#!/usr/bin/env bash">
ERROR: noBrokenSymlinks: the symlink /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/run_tests points to a missing target /nix/store/jmkvy216mirw>
ERROR: noBrokenSymlinks: the symlink /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/tests/run_tests_in_isolation points to a missing target /nix>
ERROR: noBrokenSymlinks: the symlink /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/tests/helpers/helpers.sh points to a missing target /nix/sto>
ERROR: noBrokenSymlinks: found 3 dangling symlinks and 0 reflexive symlinks
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/etc/nixpkgs`

### Notify maintainers

@RonanMacF 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380180
