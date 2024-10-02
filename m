From: "josvazg" <josvazg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lima not supporting vz in Mac - works when compiled manually
Date: Wed, 02 Oct 2024 20:19:38 +0000
Message-ID: <346006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346006
X-GitHub-Login: josvazg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The lima **nix** package is unable to use `vz` in Mac due to some build tooling being stale regarding the MacOS SDK version it "sees".

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use nix package lima in a current Mac (Eg a M1) with SDK 15.0 
2. Try to start a VM using `vz`.
3. See it fail: `FATA[0000] vm driver 'vz' needs macOS 13 or later (Hint: try recompiling Lima if you are seeing this error on macOS 13) `
4. Compile manually on the same machine (repository: https://github.com/lima-vm/lima cmd: `make binaries`)
5. See that binary work where the nix one failed.

### Expected behavior

I would expect the nix package would work with `vz` just like the manual compilation does.

### Additional context

Was trying to write a flake to reproduce and debug. This is what I found out:
- The [lima Makefile would disable `vz` explicitly](https://github.com/lima-vm/lima/blob/master/Makefile#L23) depending on the output of `xcrun` tool.
- The `xcrun` tool run by the nix package is within the nix package `xcbuild` [which replaces xcrun with a script wrapper](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/xcbuild/wrapper.nix)
- Such script seems to be stalled in the past at `MacOS11.0.sdk`

Seems the script itself is dynamic. Does it mean it basically depends on what version of MacOS X is running it?
Is there any easy known workaround to get this nix package working with `vz`?

### Notify maintainers

@r-ryantm 
@wegank


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346006
