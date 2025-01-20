From: "johanneskastl" <johanneskastl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ansible: How to install additional python modules to be used by Ansible (or: Ansible cannot find the kubernetes module on the installed python)?
Date: Mon, 20 Jan 2025 17:41:00 +0000
Message-ID: <375350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375350
X-GitHub-Login: johanneskastl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When running Ansible against localhost, using the kubernetes.core collection, the python `kubernetes` module is not found.

Is it possible to install additional modules for Ansible? It seems that there are two optional switches to allow some hardcoded things to be installed in addition:

https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/python-modules/ansible/default.nix#L18
https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/python-modules/ansible/default.nix#L65

Is there an easy way to extend that list of python modules?

Or should the kubernetes module, installed in addition, be found by Ansible?

### Steps to reproduce

I have an Ansible playbook that has `localhost` as target and uses a module in the `kubernetes.core` collection. This collections requires the python kubernetes module to be installed on the machine (in my case localhost).

I have installed this package (using home-manager, but that should not matter):

```
  home.packages = with pkgs; [
      ansible
      ansible-lint
[...]
      python3Packages.kubernetes
```

When running this playbook, Ansible uses `/nix/store/kjgslpdqchx1sm7a5h9xibi5rrqcqfnl-python3-3.12.8/bin/python3.12` as python interpreter, which should have the module available.

But it fails:

```
fatal: [localhost]: FAILED! => {"changed": false, "msg": "Failed to import the required Python library (kubernetes) on sarabi's Python /nix/store/kjgslpdqchx1sm7a5h9xibi5rrqcqfnl-python3-3.12.8/bin/python3.12. Please read the module documentation and install it in the appropriate location. If the required library is installed, but Ansible is using the wrong Python interpreter, please consult the documentation on ansible_python_interpreter"} 
```

The kubernetes module is being installed in `/nix/store/lfw0qf5094nxx73mk9kyniql0x44h2i7-python3.12-kubernetes-30.1.0/` and contains python3.12 related things (not sure if this is correct).



### Expected behaviour

Ansible should be able to use an installed python module (or there should be a way to add additional modules to the ansible package)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.713387.107d5ef05c0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(XXX): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

Apparently there are no maintainers:
https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/python-modules/ansible/default.nix#L92

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375350
