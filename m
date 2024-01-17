From: "stinkiestdog" <stinkiestdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudatext: Cannot find pkexec (/bin/cp)
Date: Wed, 17 Jan 2024 05:21:02 +0000
Message-ID: <281465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281465
X-GitHub-Login: stinkiestdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cudatext's code for elevation via pkexec references /bin/cp directly

### Steps To Reproduce
1. Install cudatext + pkexec
2. Attempt to save a file in cudatext which requires root permission (ex: /etc/nixos/configuration.nix)
3. Receive `EFileNotFoundException Cannot find "pkexec" program to copy as root...`

### Expected behavior
pkexec window is opened and after authentication the file is saved

### Additional context
The error reported by cudatext is misleading, the actual issue is that cudatext is attempting to copy the file from a temp directory to the real location after elevating using a direct reference to `/bin/cp`
[Source](https://github.com/Alexey-T/CudaText/blob/c01f2b279fa1bf985842dcc03e97928347f3b1f4/app/proc_editor_saving.pas#L69)

I was able to workaround this bug by creating a symlink to the cp program in `/bin/cp`. With this, cudatext properly prompted via pkexec and saved the file as expected. I'm unclear on the proper way to fix this in NixOS, as I'm fairly new to it, thus the lack of PR.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@host:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux
copying path '/nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 23.11 (Tapir), 23.11.2962.b8dd8be3c790`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281465
