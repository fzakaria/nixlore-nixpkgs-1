From: "fredclausen" <fredclausen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pay-respects: home manager with zsh fails
Date: Fri, 04 Apr 2025 18:27:22 +0000
Message-ID: <396083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396083
X-GitHub-Login: fredclausen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Enabling zsh in home manager, along with pay-respects, causes the shell to hang on load. The issue appears to be specifically the `command_not_found_handler`.

### Steps to reproduce

```nix
{
  lib,
  pkgs,
  config,
  ...
}:
{
  config = {
    home-manager.users.fred = {
      programs.zsh = {
        enable = true;
      };
       programs.pay-respects = {
        enable = true;
      };
    };
  };
}
```

Is the minimum reproducible config.

### Expected behaviour

pay respects should inject the command_not_found_handler, along with alias to `f`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

pay-respects injects the following when `eval "$(pay-respects zsh --alias)` is run, which is what I assume the package is set up to inject in to the startup process of zsh.

```shell
command_not_found_handler() {
  eval $(_PR_LAST_COMMAND="$@" _PR_SHELL="zsh" _PR_ALIAS="`alias`" _PR_MODE="cnf" "zsh")
}

alias f='eval $(_PR_LAST_COMMAND="$(fc -ln -1)" _PR_ALIAS="`alias`" _PR_SHELL="zsh" "pay-respects")'
```

This fails. The shell fails to drop to a prompt. Control-C doesn't work.

Manually injecting the following in to zsh through HM causes pay-respects to work just fine

```shell
command_not_found_handler() {
  env _PR_LAST_COMMAND="$@" _PR_SHELL="zsh" _PR_MODE="cnf" _PR_ALIAS="`alias`" pay-respects
}

alias f='eval $(_PR_LAST_COMMAND="$(fc -ln -1)" _PR_ALIAS="`alias`" _PR_SHELL="zsh" "pay-respects")'
```

This may not be a pay-respects issue, and if it's not I apologize and please let me know the proper place to file a bug report. *Any* eval statement in the command_not_found_handler will cause the shell to hang on startup, or after manually injecting the command_not_found_handler with an eval statement in the terminal you will see the terminal hang.

### System metadata

```shell
nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                     3s
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.21, NixOS, 25.05 (Warbler), 25.05.20250402.2c8d3f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source`
```

### Notify maintainers

@SigmaSquadron @bloxx12 @ALameLlama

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
GitHub: https://github.com/NixOS/nixpkgs/issues/396083
