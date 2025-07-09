From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/forgejo: Can't bind built-in SSH server to privileged ports (< 1024, e.g. 22)
Date: Wed, 09 Jul 2025 14:18:25 +0000
Message-ID: <423795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423795
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Forgejo throws a `Failed to start SSH server: listen tcp :22: bind: permission denied`, whenever you try to start the SSH server on a privelaged port (22 in this case). It does work if I, for example, set the port to `2222`, but this isn't the default behavior, nor the one I want.

### Steps to reproduce

1. Enable forgejo service
2. Set `server.START_SSH_SERVER = true`
3. Rebuild
4. Service fails to start, error in logs

### Expected behaviour

Forgejo should listen on port 22.

### Screenshots

_No response_

### Relevant log output

```console
Jul 09 10:22:54 quadraticserver gitea[763124]: Adding SSH host key: /var/lib/forgejo/data/ssh/gitea.rsa
Jul 09 10:22:54 quadraticserver gitea[763124]: Issue Indexer Initialization took 1.531319ms
Jul 09 10:22:54 quadraticserver gitea[763124]: SSH server started on :22. Cipher list ([chacha20-poly1305@openssh.com aes128-ctr aes192-ctr aes256-ctr aes128-gcm@openssh.com aes256-gcm@openssh.com]), key exchange algorithm>
Jul 09 10:22:54 quadraticserver gitea[763124]: Populating the repo stats indexer with existing repositories
Jul 09 10:22:54 quadraticserver gitea[763124]: Done (re)populating the repo stats indexer with existing repositories
Jul 09 10:22:54 quadraticserver gitea[763124]: Starting new SSH server: tcp::22 on PID: 763124
Jul 09 10:22:54 quadraticserver gitea[763124]: Unable to GetListener: listen tcp :22: bind: permission denied
Jul 09 10:22:54 quadraticserver gitea[763124]: Failed to start SSH server: listen tcp :22: bind: permission denied
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11.20250706.1fd8bad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/quadradical/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/quadradical/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/quadradical/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/quadradical/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/quadradical/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/fqr8b622ld52fifi77h3bgamp1b5xzy9-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3j073h93daccd3sk5nvm241sdpnd1aqz-lix-2.91.3/share`
 - nixpkgs: `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source`

### Notify maintainers

@emilylange @urandom2 @bendlas @adamcstephens @nycodeghg @pyrox0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423795
