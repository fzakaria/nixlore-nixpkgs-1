From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ping: socket: Operation not permitted in proxmox lxc container
Date: Tue, 11 Jun 2024 13:58:20 +0000
Message-ID: <319071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319071
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When bulding an lxc template with `modules/virtualization/proxmox-lxc.nix` and the `config.system.build.tarball`, the ping binary does not work as the not root user, giving:
```console
ping 1.1.1.1
ping: socktype: SOCK_RAW
ping: socket: Operation not permitted
ping: => missing cap_net_raw+p capability or setuid?
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. clone my config repo: https://github.com/gabevenberg/nix-config
2. remove the nix-secrets input (private repo).
3. run `nix build .#proxmox
4. take the resulting tarball and upload to proxmox as an lxc template
5. create a container based on the template
6. ssh in (without nix-secrets repo, password is 'nixos') and attempt to run ping.

### Expected behavior
The ping binary successfully pings something.

### Additional context
the Home-manager systemd service also fails, but that might be a separate bug, reported [here](https://github.com/nix-community/home-manager/issues/5531)

### Notify maintainers

@illustris 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.131-1-pve, NixOS, 24.05 (Uakari), 24.05.20240421.6143fc5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/cc0ribc27c349w1v2anrby7z8kigy5pq-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319071
