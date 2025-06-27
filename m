From: "Cubixmeister" <Cubixmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubefwd: /etc/hosts is not writeable
Date: Fri, 27 Jun 2025 22:02:13 +0000
Message-ID: <420646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420646
X-GitHub-Login: Cubixmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`kubefwd` requires `/etc/hosts` to be writeable to add remote kubernetes cluster service hostnames there. By default on NixOS `/etc/hosts` is a symlink to `/etc/static/hosts` and further to `/nix/store/...`.  This makes `/etc/hosts` read-only.

### Steps to reproduce

run `sudo kubefwd svc` with working kubeconfig

### Expected behaviour

kubefwd should be able to make k8s services resolvable

### Screenshots

_No response_

### Relevant log output
```console
INFO[22:56:57]  _          _           __             _     
INFO[22:56:57] | | ___   _| |__   ___ / _|_      ____| |    
INFO[22:56:57] | |/ / | | | '_ \ / _ \ |_\ \ /\ / / _  |    
INFO[22:56:57] |   <| |_| | |_) |  __/  _|\ V  V / (_| |    
INFO[22:56:57] |_|\_\\__,_|_.__/ \___|_|   \_/\_/ \__,_|    
INFO[22:56:57]                                              
INFO[22:56:57] Version 1.22.5                               
INFO[22:56:57] https://github.com/txn2/kubefwd              
INFO[22:56:57]                                              
INFO[22:56:57] Press [Ctrl-C] to stop forwarding.           
INFO[22:56:57] 'cat /etc/hosts' to see all host entries.    
INFO[22:56:57] Loaded hosts file /etc/hosts                 
INFO[22:56:57] HostFile management: Original hosts backup already exists at /home/cubix/hosts.original 
INFO[22:56:57] Successfully connected context: default      
WARN[22:56:57] WARNING: No Running Pods returned for service <censored>
INFO[22:56:57] Port-Forward:       127.1.27.1 mysql:3306 to pod mysql-0:3306 
INFO[22:56:57] Port-Forward:       127.1.27.1 mysql:33061 to pod mysql-0:33061 
ERRO[22:56:57] Error saving hosts fileopen /etc/hosts: read-only file system 
ERRO[22:56:57] Error saving hosts fileopen /etc/hosts: read-only file system
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.11 (Xantusia), 25.11pre802366.292fa7d4f651`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/vxgvkqagqdy0nr1dgsl8zr10c2j27g66-nixos/nixos`

### Notify maintainers

@IogaMaster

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420646
