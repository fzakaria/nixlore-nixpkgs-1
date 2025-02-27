From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: forgejo: changing `stateDir` makes service unable to start
Date: Thu, 27 Feb 2025 17:02:17 +0000
Message-ID: <385595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385595
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Using the option `services.forgejo.stateDir` makes the service unable to start. It complains about app.ini being unwritable after trying to access secrets files in `/run/credentials`.

### Steps to reproduce

Set `stateDir` to a different location

### Expected behaviour

It works and uses the new statedir.

### Screenshots

_No response_

### Relevant log output

```console
Feb 26 14:47:37 uWebServer systemd[1]: Starting Forgejo (Beyond coding. We forge.)...
Feb 26 14:47:37 uWebServer forgejo-pre-start[1764]: 2025/02/26 14:47:37 ...etting/config_env.go:134:EnvironmentToConfig() [E] Error reading file for FORGEJO__SECURITY__SECRET_KEY__FILE : /run/credentials/forgejo.service/FORGEJO__SECURITY__SECRET_KEY__FILE%!(EXTRA *fs.PathError=open /run/credentials/forgejo.service/FORGEJO__SECURITY__SECRET_KEY__FILE: permission denied)
Feb 26 14:47:37 uWebServer forgejo-pre-start[1764]: 2025/02/26 14:47:37 ...etting/config_env.go:134:EnvironmentToConfig() [E] Error reading file for FORGEJO__OAUTH2__JWT_SECRET__FILE : /run/credentials/forgejo.service/FORGEJO__OAUTH2__JWT_SECRET__FILE%!(EXTRA *fs.PathError=open /run/credentials/forgejo.service/FORGEJO__OAUTH2__JWT_SECRET__FILE: permission denied)
Feb 26 14:47:37 uWebServer forgejo-pre-start[1771]: 2025/02/26 14:47:37 .../setting/security.go:100:generateSaveInternalToken() [F] Error saving internal token: failed to save "/media2/forgejo/repos/custom/conf/app.ini": open /media2/forgejo/repos/custom/conf/app.ini: permission denied
Feb 26 14:47:37 uWebServer systemd[1]: forgejo.service: Control process exited, code=exited, status=1/FAILURE
Feb 26 14:47:37 uWebServer systemd[1]: forgejo.service: Failed with result 'exit-code'.
Feb 26 14:47:37 uWebServer systemd[1]: Failed to start Forgejo (Beyond coding. We forge.).
```

### Additional context

I ran out of space on my main disk, necessitating this.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11, NixOS, 24.11 (Vicuna), 24.11.20250223.04ef94c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, riscv64-linux, x86_64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/krutonium/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/krutonium/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/krutonium/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/krutonium/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/5scf0nbm0j6b2g4szwc4wkymgdzpk6b2-lix-2.92.0/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/qxm3knblqapg1463b1pwjn7isla5v164-source`

### Notify maintainers

@emilylange 
@urandom2 
@bendlas 
@adamcstephens 
@NyCodeGHG 
@pyrox0 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/385595
