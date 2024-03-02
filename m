From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should virtualisation.disksize be nullable?
Date: Sat, 02 Mar 2024 22:54:32 +0000
Message-ID: <292901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292901
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting nixos option `virtualisation.disksize` to null, which is legal according to typechecks
https://github.com/NixOS/nixpkgs/blob/9e2274928b2467b604cdee4d8831232f097ea7ba/nixos/modules/virtualisation/qemu-vm.nix#L355-L357

results in an invalid disk size value passed to `qemu-img create`

https://github.com/NixOS/nixpkgs/blob/9e2274928b2467b604cdee4d8831232f097ea7ba/nixos/modules/virtualisation/qemu-vm.nix#L124

Launching the script, aka system build attribute `config.system.build.vm`, will throw an error at the disk creation stage mentioning an invalid argument for the size parameter.
```text
Disk image do not exist, creating the virtualisation disk image...
qemu-img: Invalid image size specified. You may use k, M, G, T, P or E suffixes for
qemu-img: kilobytes, megabytes, gigabytes, terabytes, petabytes and exabytes.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Initialize new flake
2. Create output attribute `machine` with value of basic nixosSystem
3. Add option `virtualisation.diskSize = null;`
4. Build attribute `.#machine.config.system.build.vm`
5. Run ./result

### Expected behavior
Launching ./result will create a qcow disk and launch qemu with the machine configuration.

### Additional context
I found this bug through changes in nixos-generators. I've created an issue in their repo first, but their changes might be technically correct. REF; https://github.com/nix-community/nixos-generators/issues/306

### Notify maintainers
No maintainers list within that nixos module file. Pinging @rnhmjoj as last change author on the type of virtualisation.disksize.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.11 (Tapir), 23.11.20230828.48516a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/9y932x095yqpr33blix323r3ybn75c27-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292901
