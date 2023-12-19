From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpu-screen-recorder: does not support security.wrappers
Date: Tue, 19 Dec 2023 19:25:12 +0000
Message-ID: <275481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275481
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

gpu-screen-recorder supports having one of its components installed setuid, to avoid a password prompt when starting a recording. This doesn't currently work, but could with a couple of changes to gpu-screen-recorder and gpu-screen-recorder-gtk:

- change `--prefix` to `--suffix` in the $PATH-editing for gpu-screen-recorder, so that it finds the wrapped gsr-kms-server binary rather than the one in the package
- add /run/wrappers/bin to the start of $PATH for gpu-screen-recorder-gtk

See https://github.com/sersorrel/sys/commit/fa3b356f2df17412312c930587edd8acdfb65a69 for details. (I don't remember why the different solutions are necessary for the two components, unfortunately – but anyone who has the energy should absolutely feel free to steal all my code changes and upstream them)

Then, setting up gpu-screen-recorder to work without entering a password is as simple as using the following NixOS config (which could be added to a `services.gpu-screen-recorder` module, for example):
```nix
{
  security.wrappers."gsr-kms-server" = {
    owner = "root";
    group = "root";
    capabilities = "cap_sys_admin+ep";
    source = "${pkgs.gpu-screen-recorder}/bin/gsr-kms-server";
  };
}
```
### Notify maintainers

@babbaj

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.6, NixOS, 24.05 (Uakari), 24.05.20231211.a9bf124`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275481
