From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: foundationdb: segmentation faults in stable (24.11) and unstable, and issues in service module
Date: Sun, 02 Feb 2025 17:38:42 +0000
Message-ID: <378888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378888
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

On stable, both `fdbserver` and `backup_agent` segfault, on unstable, only `backup_agent` does.

I'm testing both of them from a stable NixOS.

Maybe related to https://github.com/NixOS/nixpkgs/issues/319537 but I guess not because comments said the issue was resolved with the `7.3` release but in my case, it is not.

### Steps to reproduce

`services.foundationdb.enable = true`

### Expected behaviour

no segfaults

### Screenshots

_No response_

### Relevant log output

```console
Feb 02 18:17:12 nixos-xps foundationdb-start[1621966]: Time="1738516632.408129" Severity="10" LogGroup="default" Process="fdbserver.4500": Launching /nix/store/b26s83sydzyvc040vfv4q3jvjllj8pmd-foundationdb-7.1.32/bin/fdbserver (1624402) for fdbserver.4500
Feb 02 18:17:12 nixos-xps foundationdb-start[1621966]: Time="1738516632.411724" Severity="40" LogGroup="default" Process="fdbserver.4500": SIGNAL: Segmentation fault (11)
Feb 02 18:17:12 nixos-xps foundationdb-start[1621966]: Time="1738516632.411740" Severity="40" LogGroup="default" Process="fdbserver.4500": Trace: addr2line -e fdbserver.debug -p -C -f -i 0x1dfa4bc 0x1e1746d 0x1e15eb3 0x1e1649b 0x1e172a3 0x1e15eb3 0x1e15fa1 0x1e1649b 0x2445053 0x1dc418d 0x1de0bf4 0x1ce7d4c 0x13b33da 0xe027da 0x7f8a7565227e
Feb 02 18:17:12 nixos-xps foundationdb-start[1621966]: Time="1738516632.493409" Severity="20" LogGroup="default" Process="backup_agent.1": Process 1624396 terminated by signal 11, restarting in 11 seconds
Feb 02 18:17:12 nixos-xps foundationdb-start[1621966]: Time="1738516632.701371" Severity="20" LogGroup="default" Process="fdbserver.4500": Process 1624402 terminated by signal 11, restarting in 11 seconds
Feb 02 18:17:23 nixos-xps foundationdb-start[1621966]: Time="1738516643.493863" Severity="10" LogGroup="default" Process="backup_agent.1": Launching /nix/store/b26s83sydzyvc040vfv4q3jvjllj8pmd-foundationdb-7.1.32/libexec/backup_agent (1624431) for backup_agent.1
Feb 02 18:17:23 nixos-xps foundationdb-start[1621966]: Time="1738516643.497288" Severity="40" LogGroup="default" Process="backup_agent.1": SIGNAL: Segmentation fault (11)
Feb 02 18:17:23 nixos-xps foundationdb-start[1621966]: Time="1738516643.497303" Severity="40" LogGroup="default" Process="backup_agent.1": Trace: addr2line -e backup_agent.debug -p -C -f -i 0x6cbecc 0x6c083d 0x6c2833 0x6c2921 0x6c2e1b 0xc82dd3 0xc83210 0x8f4c37 0x673844 0x7f7e1358027e
Feb 02 18:17:23 nixos-xps foundationdb-start[1621966]: Time="1738516643.654609" Severity="20" LogGroup="default" Process="backup_agent.1": Process 1624431 terminated by signal 11, restarting in 9 seconds
```

### Additional context

I tried to recompile fdb with the debug options enabled and trace it with gdb but it took forever to build and didn't give any more symbols.

I'm not a pro with using gdb on nix compiled packages so instead I packaged the official binaries to move forward: https://github.com/PaulGrandperrin/nix-systems/blob/main/packages/foundationdb-bin/package.nix

It works well, and it made me see that there are other issues with the NixOS service module:
- the way the pidfile/lockfile option is coded creates 2 connected issues:
  - fdb needs write permission to the parent of the file to be able to recreate it when needed but it is not done in the module
  - the `PIDFile` option in systemd, makes systemd delete the file when the service is stopped, which on the next `start` will make `fdb` try to create it, but won't be able to because it won't have the write permission on the parent dir. Also `PIDFile` is for `forking` services, not simple ones and it's also deprecated anyway.
- the line `PermissionsStartOnly = true;` needs to be removed because otherwise the cluster file created on the first run is owned by root which then prevents `fdb` from changing the file when needed, like when updating the coordinators or the cluster description. Also, I think this option is deprecated too.

Here is my adapted service module file: https://github.com/PaulGrandperrin/nix-systems/blob/main/nixosModules/shared/foundationdb.nix

I can create a PR if you wish.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 24.11 (Vicuna), 24.11.20250128.2b4230b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /run/secrets/github-public-access-token
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/af01sq1rbshb0prpd7jf35l0a7dcvgzi-lix-2.91.1/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/kk716acdv77mkpdmiv83apbamz639xia-source`

### Notify maintainers

@thoughtpolice  @lostnet 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/378888
