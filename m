From: "Keivan-sf" <Keivan-sf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker setting `extraOptions` does not pass arguments and causes startup failure
Date: Fri, 08 Nov 2024 17:16:32 +0000
Message-ID: <354545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354545
X-GitHub-Login: Keivan-sf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
in `virtualisation.docker.daemon.settings` the `extraOptions` field has a description as follows:

https://github.com/NixOS/nixpkgs/blob/dba414932936fde69f0606b4f1d87c5bc0003ede/nixos/modules/virtualisation/docker.nix#L117-L125

However, defining it, will simply result in a docker config file like this:
```json
{
  "extraOptions": "--registry-mirror test",
  "group": "docker",
  "hosts": [
    "fd://"
  ],
  "live-restore": true,
  "log-driver": "journald"
}
```
which then leads to docker service failing on startup. And as of my understanding there is no such field called `extraOptions` in offical docker docs

### Steps To Reproduce
Steps to reproduce the behavior:
1. use `extraOptions` like below:
```nix
virtualisation.docker.daemon.settings = {
  extraOptions = "--registry-mirror test";
};
```
### Expected behavior
The option `--registry-mirror test` should have been passed to docker daemon command  as the `extraOptions` description suggests.

### Notify maintainers
@tailhook @offlinehacker @stuebinm

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.05 (Uakari), 24.05.20241020.8917291`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/2iip9qgn6k4if6q97pp1x3bcblc56jr3-source
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354545
