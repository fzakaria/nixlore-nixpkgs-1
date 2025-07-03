From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/headscale: UMASK limits group access to control socket
Date: Thu, 03 Jul 2025 09:20:09 +0000
Message-ID: <422021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422021
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The unix control socket used by the headscale CLI is not created at /run/headscale/headscale.sock with permissions 0o750.

```text
[root@01-headscale-nue:~]# sudo namei -l /run/headscale/headscale.sock 
f: /run/headscale/headscale.sock
drwxr-xr-x root      root      /
drwxr-xr-x root      root      run
drwxr-x--- headscale headscale headscale
srwx------ headscale headscale headscale.sock
```

There should be read/execute permissions for the group on the socket, as pointed out by the configuration lines

https://github.com/NixOS/nixpkgs/blob/535b23b32b890b116f6660992c48c03e13c78c87/nixos/modules/services/networking/headscale.nix#L640-L641

but the defined permission UMask restricts group permissions on files created by the process.

https://github.com/NixOS/nixpkgs/blob/535b23b32b890b116f6660992c48c03e13c78c87/nixos/modules/services/networking/headscale.nix#L662

### Steps to reproduce

create nixos machine with configuration that enables headscale, minimal working configuration (omitted), and explicit permissions for the socket;

```nix
services.headscale.enable = true;
# Allow the control socket to be used by users of the group headscale
services.headscale.settings.unix_socket_permission = "0750";
```

### Expected behaviour

The file at path /run/headscale/headscale.sock has permissions 0o750

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

The namei output comes from a machine with this specification (tracks stable, but cause is still present at unstable) 
 
- system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250605.4792576`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/0sg4h9ihh33mpg0lsc8idsir4zb9p2xj-source`

### Notify maintainers

@kradalby @Misterio77 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/422021
