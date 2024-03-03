From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild` and `nix build` use different TMPDIR for builddirs
Date: Sun, 03 Mar 2024 23:37:55 +0000
Message-ID: <293114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293114
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When having customised the TMPDIR to use by the nix daemon, this setting is respected by `nix build`, but `nixos-rebuild` still puts its build directories into `/tmp/`.

As my `/tmp/` resides on a tmpfs and I sometimes need to build artifacts that require more space (in this particular case, the linux kernel), I've set up a different TMPDIR for the nix-daemon:

```nix
  systemd.services.nix-daemon.environment.TMPDIR = "/var/tmp";
```

When using the `nix` command to build my system, the build directories now indeed are something like `/var/tmp/nix-build-linux-6.8-rc6.drv-0`.
`nix build -L .\#nixosConfigurations.$(hostname).config.system.build.toplevel`
But when using `nixos-rebuild` they are still placed in `/tmp/nix-build-linux-6.8-rc6.drv-0`.
`sudo nixos-rebuild switch --flake "$HOME/nixconfigs#" -L`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a custom TMPDIR for the nix daemon in your nixos config: `systemd.services.nix-daemon.environment.TMPDIR = "/var/tmp";` and switch to that new system config for it to take effect.
2. Add some derivation to your system config that needs to be built locally with some longer built times.
3. Rebuild your system using `nixos-rebuild switch`, however exactly that's done in your setup.
4. `ls /tmp/ && ls /var/tmp`
5. Observe that the `nix-build` tmpdirs are still created in `/tmp`, not `/var/tmp/`
6. Rebuild your system via `nix build` (see example above). Alternatively, just build any derivation with `nix build`.
7. `ls /tmp/ && ls /var/tmp`
8. Observe that the `nix-build` tmpdirs are now created in `/var/tmp/`

### Expected behavior
I expect both build methods to use the same build directory location, which shall be the TMPDIR set up for the nix-daemon.service.

### Additional context
I quickly skimmed the `nixos-rebuild` bash script and noticed that it does some invocations of `mktemp` on its own. But according to my judgement, the result of it is never passed over to nix-daemon in any meaningful way but is only used for things like the system build `result` output symlink.

### Notify maintainers

@Profpatsch 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-rc5, NixOS, 23.11 (Tapir), 23.11.20240301.79baff8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/52yawfmb2rz0sm07px5zcrgv3y78v27v-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293114
