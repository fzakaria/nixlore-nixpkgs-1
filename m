From: "jacob-swanson" <jacob-swanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Podman not working after upgrading to 23.11 (sd-bus not found)
Date: Thu, 30 Nov 2023 03:46:23 +0000
Message-ID: <271099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271099
X-GitHub-Login: jacob-swanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading nixpkgs from 23.05 to 23.11, podman is no longer working. After rolling back to 23.05, it works again. 

I tried rebooting and `podman system reset`, which did not fix the issue.

### Steps To Reproduce
1. Have podman setup on 23.05.
2. Upgrade to 23.11.
3. Try to run podman container.
4. Get error about sd-bus not found.

### Expected behavior
I expect podman to work on 23.11.

### Additional context
NixOS is running in Proxmox LXC containers, and I'm deploying them using colmena.

Relevant pieces of my config:
```nix 
imports = [ (modulesPath + "/virtualisation/proxmox-lxc.nix") ];

virtualisation = {
  podman = {
    enable = true;
    extraPackages = with pkgs; [ zfs ];
    autoPrune = { enable = true; };
  };
};
```

Console output:
```console
[root@esphome:~]# podman run hello-world
✔ docker.io/library/hello-world:latest
Trying to pull docker.io/library/hello-world:latest...
Getting image source signatures
Copying blob 719385e32844 done   | 
Copying config 9c7a54a9a4 done   | 
Writing manifest to image destination
Error: crun: cannot open sd-bus: No such file or directory: OCI runtime attempted to invoke a command that was not found
```

### Notify maintainers

@adisbladis 
@saschagrunert 
@vdemeester 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.16-19-pve, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/19kjl5p3hx3l51yfnii653a3qzm4l6hf-source`
```
(Note: this was run on my deployment machine for colmena, not the machine with the issue) 

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271099
