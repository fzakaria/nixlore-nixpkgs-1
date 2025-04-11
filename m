From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: the wrapper fails to build with `extraPrefsFiles` as a list of relative paths
Date: Fri, 11 Apr 2025 10:54:39 +0000
Message-ID: <397907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397907
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Before `programs.firefox.autoConfigFiles` was introduced, I used to do this:
```nix
{
  programs.firefox.autoConfig = builtins.readFile ./firefox.js; # this file contains my config values
}
```

I just tried to change the setting like this:
```nix
{
  programs.firefox.autoConfigFiles = [./firefox.js];
}
```
but now Nix fails to build it: allegedly, `firefox.js` doesn't exist. In case you suspect a `git add` failure: this file has been tracked before and hasn't changed.

### Steps to reproduce

The NixOS config in question: https://codeberg.org/acidbong/nixos/src/commit/658f13328d153aad22fb7e36145bbdb0d044af4e/modules/desktop/default.nix#L113-L118 (it's a flake and thus is pinned)
1. change the `autoConfig` attr as described in the previous section
2. `nixos-rebuild` on it
3. see Nix fail to build

### Expected behaviour

The wrapper should accept such files

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/8znwg5clgmq3r79nri0znciyzp5j9cqf-firefox-137.0.drv' failed with exit code 1;
       last 2 log lines:
       > structuredAttrs is enabled
       > cat: /nix/store/c9113dmf9ygngg0v7cdnhn66nx7yn00j-source/modules/desktop/firefox.js: No such file or directory

# a note from me: that path does exist and can be `stat` or `cat` on
```

### Additional context

I'm using Librewolf, but this happens with `firefox.package = pkgs.firefox;` as well. Same behaviour is present in both my pin of `nixpkgs/nixos-unstable` and `nixpkgs/master`, I haven't checked out older commits/branches/`nixos-24.11`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.21, NixOS, 25.05 (Warbler), 25.05.20250406.063dece`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/acid/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/acid/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/acid/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/acid/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/a2flf07pp6qqg9l0n5ynby99vxd55r8p-lix-2.91.1/share`
 - nixpkgs: `/nix/store/1xq1i0sygpz909157jdgg8jijvbjpvrg-source`



### Notify maintainers

@danth @linsui (module maintainers)
@mweinelt @lovesegfault (firefox maintainers)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397907
