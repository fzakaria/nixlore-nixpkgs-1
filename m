From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: direnv: breaks in pre-existing shell session after gc
Date: Tue, 06 May 2025 17:35:29 +0000
Message-ID: <404692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404692
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After a profile update and a gc, a shell that was started before the update will get messages like this on every prompt:

```
-bash: /nix/store/7hhiy9awcws07p6bi6hfdb3vln1ws118-direnv-2.36.0/bin/direnv: No such file or directory
```

and the shell no longer has direnv capability.

### Steps to reproduce

1. Start a shell
2. Install the `direnv` hook using (eg) `eval "$(direnv hook bash)"` (if not already done from `.bashrc`)
3. Install a new version of `direnv` in the profile
4. `nix-collect-garbage -d`


### Expected behaviour

`direnv` should continue to work

### Relevant log output

```console
-bash: /nix/store/7hhiy9awcws07p6bi6hfdb3vln1ws118-direnv-2.36.0/bin/direnv: No such file or directory
```

### Additional context

The problem is that `direnv` uses an absolute path to itself when generating the hook definition with `direnv hook bash`:

```bash
_direnv_hook() {
  local previous_exit_status=$?;
  trap -- '' SIGINT;
  eval "$("/nix/store/ydp43xjrbdzcpaxc7phbw1s58f5qf38c-direnv-2.36.0/bin/direnv" export bash)";
  trap - SIGINT;
  return $previous_exit_status;
};
if [[ ";${PROMPT_COMMAND[*]:-};" != *";_direnv_hook;"* ]]; then
  if [[ "$(declare -p PROMPT_COMMAND 2>&1)" == "declare -a"* ]]; then
    PROMPT_COMMAND=(_direnv_hook "${PROMPT_COMMAND[@]}")
  else
    PROMPT_COMMAND="_direnv_hook${PROMPT_COMMAND:+;$PROMPT_COMMAND}"
  fi
fi
```

This in turn is because it's doing the equivalent of `readlink -f /proc/$$/exe`, which is a reasonable approach under the circumstances, especially on non-NixOS systems.

I've been able to work around this using a hack when setting up the hook in `.bashrc`:

```bash
eval "$(direnv hook bash | sed "s#/nix/store/.*/bin/direnv#$(which direnv)#")"
```

This replaces the fully-resolved path with the location obtained from `PATH`.

This also works:

```bash
eval "$(direnv hook bash | sed "s#/nix/store/.*/bin/##")"
```

but it leaves one open to a new `direnv` getting into scope because of a temporary addition to `PATH`, which may be undesirable.

However, I think both hacks are far from satisfactory. First, the nix build of `direnv` should really be handling this situation itself so that users can follow the standard hook-installation instructions. Second, these hacks don't handle the situation where the `direnv` that's being used to define the hook isn't the same as the one called `direnv` on `PATH`.

A better solution would be to modify `direnv` so that it uses `argv[0]`, looking it up via `PATH` if doesn't contain a directory name and making it absolute (but not fully resolved) otherwise. However, keeping it as a `nixpkgs`-specific patch could be a maintenance problem since it probably wouldn't be trivial, and I'm not sure how much sense it would make for this to be an upstream change.

A slightly weaker version of this solution would be to drop the `PATH` lookup in the non-directory case, using the value of `argv[0]` as-is to rely on `PATH` lookups at prompt time if `direnv` was found via `PATH` when defining the hook. This would be a smaller patch, and might therefore be sufficiently maintainable.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05pre793735.979daf34c8ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/r09v027mlxwzvi7wby17r4kds248xfhd-nixpkgs/nixpkgs`


### Notify maintainers

@zimbatm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404692
