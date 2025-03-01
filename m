From: "bavramor" <bavramor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to remove Open WebUI due to read-only systemd symlink in NixOS
Date: Sat, 01 Mar 2025 19:04:27 +0000
Message-ID: <386171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386171
X-GitHub-Login: bavramor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug


I am trying to remove Open WebUI from my NixOS system, but I am facing issues due to a read-only symlink in `/etc/systemd/system/.
`
Steps to reproduce:
I installed open-webui from nixos-unstable via configuration.nix:

```
environment.systemPackages = with pkgsUnstable; [
  open-webui
];
```

```
services.open-webui = {
  enable = true;
  host = "0.0.0.0";
  port = 3000;
};
```
I rebuilt the system:

`sudo nixos-rebuild switch`



### Steps to reproduce

Now, I want to remove open-webui, so I:
Deleted it from configuration.nix
Ran nixos-rebuild switch
Tried to manually remove the package from Nix store using:

```
sudo nix-store --delete /nix/store/*open-webui*
sudo nix-collect-garbage -d
```

However, the systemd symlink remains read-only and prevents complete removal:

`ls -la /etc/systemd/system/ | grep open-webui`

```
lrwxrwxrwx 1 root root 86 Jan 1 1970 open-webui.service -> /nix/store/isszjyg2i8bm5v3fkhcnf0bkpsbw0xa2-unit-

open-webui.service/open-webui.service
```

I cannot delete the symlink:

```
sudo rm -f /etc/systemd/system/open-webui.service
rm: cannot remove '/etc/systemd/system/open-webui.service': Read-only file system
```

Even remounting / as read-write does not work:

sudo mount -o remount,rw /

When I remove Open WebUI from configuration.nix and rebuild the system, all related files, including systemd symlinks, should be properly removed.

Actual behavior:
The systemd symlink remains read-only, preventing full removal of Open WebUI.

System Info:
NixOS version: 24.11
Installed from: nixos-unstable
Open WebUI version: 0.5.18 (but systemd still points to 0.3.35)


### Expected behaviour

Questions: How can I force-remove this symlink and ensure Open WebUI is completely uninstalled? Is there a proper way to prevent systemd from keeping old symlinks when packages are removed? Should nixos-rebuild switch clean up systemd units automatically, and if not, what’s the best approach?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.80, NixOS, 24.11 (Vicuna), 24.11.715026.b27ba4eb322d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers
@shivaraj-bh 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/386171
