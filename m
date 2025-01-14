From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/system/etc/etc.nix: `chmod --recursive 0755 /.rw-etc` should not be recursive? breaks ssh
Date: Tue, 14 Jan 2025 10:01:10 +0000
Message-ID: <373691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373691
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

With `nixos-rebuild switch` all files and directories in `/etc/` are `chmod` to `0755`
This breaks `sshd`.

I had this for a few days on several systems. Could not find the cause until I reinstalled a server and noticed file modes got changed immediately after `nixos-rebuild switch`.

### Steps to reproduce

`nixos-rebuild switch`
`systemctl restart sshd`

### Expected behaviour

Not change mode of all files in `/etc/`

### Screenshots

_No response_

### Relevant log output

```console
systemd[1]: sshd.service: Scheduled restart job, restart counter is at 4.
systemd[1]: Starting SSH Daemon...
systemd[1]: Started SSH Daemon.
sshd[83093]: @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
sshd[83093]: @         WARNING: UNPROTECTED PRIVATE KEY FILE!          @
sshd[83093]: @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
sshd[83093]: Permissions 0755 for '/etc/ssh/ssh_host_rsa_key' are too open.
sshd[83093]: It is required that your private key files are NOT accessible by others.
sshd[83093]: This private key will be ignored.
sshd[83093]: Unable to load host key "/etc/ssh/ssh_host_rsa_key": bad permissions
sshd[83093]: Unable to load host key: /etc/ssh/ssh_host_rsa_key
sshd[83093]: @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
sshd[83093]: @         WARNING: UNPROTECTED PRIVATE KEY FILE!          @
sshd[83093]: @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
sshd[83093]: Permissions 0755 for '/etc/ssh/ssh_host_ed25519_key' are too open.
sshd[83093]: It is required that your private key files are NOT accessible by others.
sshd[83093]: This private key will be ignored.
sshd[83093]: Unable to load host key "/etc/ssh/ssh_host_ed25519_key": bad permissions
sshd[83093]: Unable to load host key: /etc/ssh/ssh_host_ed25519_key
sshd[83093]: sshd: no hostkeys available -- exiting.
systemd[1]: sshd.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: sshd.service: Failed with result 'exit-code'.
```


### Additional context

This seems introduced in https://github.com/NixOS/nixpkgs/commit/2187d1970e627656bf3a2ed7d23d579bc66874be#diff-f405c8517067c7b4457ef1aff522344757da6ce09be9dea9379790793a1718beR274

```
              mkdir --parents /.rw-etc/upper /.rw-etc/work
              chmod --recursive 0755 /.rw-etc
```
```
$ sudo ls -l /.rw-etc/upper/ssh/
total 6
-rwxr-xr-x 1 root root  399 Jan 14 09:23 ssh_host_ed25519_key
-rwxr-xr-x 1 root root   92 Jan 14 09:23 ssh_host_ed25519_key.pub
-rwxr-xr-x 1 root root 3369 Jan 14 09:23 ssh_host_rsa_key
-rwxr-xr-x 1 root root  736 Jan 14 09:23 ssh_host_rsa_key.pub
```

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250114.2b1fca3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/2m0vyi9jxqrvqpsh1qi9gzi6iikn0rxk-source`
 ```

### Notify maintainers

@r-vdp 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373691
