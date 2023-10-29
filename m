From: "tmarkov" <tmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Conda not working on WSL
Date: Sun, 29 Oct 2023 23:02:32 +0000
Message-ID: <264256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264256
X-GitHub-Login: tmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`conda-shell` fails to start on WSL with the following message:
```
» conda-shell
bwrap: Can't mount tmpfs on /newroot/tmp/.X11-unix: No such file or directory
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. I'm using ubuntu on WSL with nix installed
2. `> nix-shell -p conda`
3. `> conda-shell`

### Expected behavior
Opens a shell with a conda env

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/kajzlkh8kydmflf8ir8iid9ig0zrd90n-nix-info
copying path '/nix/store/kajzlkh8kydmflf8ir8iid9ig0zrd90n-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.102.1-microsoft-standard-WSL2, Ubuntu, 22.04.2 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.1`
 - channels(user): `"nixpkgs"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264256
