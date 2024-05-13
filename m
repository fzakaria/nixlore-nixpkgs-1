From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tts: tts-server: error: argument --use_cuda: expected one argument
Date: Mon, 13 May 2024 19:24:12 +0000
Message-ID: <311447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311447
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
set `services.tts.servers.english.useCuda = true;` and get the error in systemd log:
`tts-server: error: argument --use_cuda: expected one argument`
service failed to start.

`--use_cuda` should be followed by `true` to enable cuda support.

```console
$ tts-server --help
...
  --use_cuda USE_CUDA   true to use CUDA.
...
```

https://github.com/NixOS/nixpkgs/blob/cfda13b1632c0ca09f8f6021e5d6f1802c83bc44/nixos/modules/services/audio/tts.nix#L106

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.tts.servers.english.useCuda = true;`
2. `nixos-rebuild switch`
3. systemd error: `tts-server: error: argument --use_cuda: expected one argument`, service failed to start.

### Expected behavior
systemd service start normally



### Notify maintainers


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.81-hardened1, NixOS, 23.11 (Tapir), 23.11.20240512.44072e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311447
