From: "minikN" <minikN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot load `amdgpu` after updating flake
Date: Tue, 30 Jan 2024 20:53:30 +0000
Message-ID: <285092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285092
X-GitHub-Login: minikN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I recently [updated](https://github.com/minikN/nix/commit/321e0877e8104776332dfa32c87fb27facf7a109) my `flake.lock` using `nix flake update`. After that commit, the `amdgpu` kernel module can't be loaded anymore:
![image](https://github.com/NixOS/nixpkgs/assets/1888338/68cb5724-10e0-4a91-8dc9-d28dce7fab54)

After reverting that commit, it works again. [Here](https://github.com/minikN/nix) is my config, and [here](https://github.com/minikN/nix/blob/master/machines/workhorse.nix) the config specific to that machine.

It's a TUXEDO Pulse 15 Gen 2 laptop. 

Output of `cat /proc/cpuinfo` (if that's important): https://paste.debian.net/1305813

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update flake using `cd /path/to/repo && sudo nix flake update`
2. Rebuild system using `sudo nixos-rebuild --flake .#`
3. Reboot

### Expected behavior
`amdgpu` module should be loaded fine

### Screenshots
See above


### Notify maintainers
@corngood 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
db > nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                  
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/2bk3cqpj26fi3fwgshgg3k0fxwz0h55g-nix-info
copying path '/nix/store/2bk3cqpj26fi3fwgshgg3k0fxwz0h55g-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 24.05 (Uakari), 24.05.20231227.cfc3698`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285092
