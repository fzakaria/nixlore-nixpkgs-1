From: "fbettag" <fbettag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab is missing GitLab agent server (KAS)
Date: Wed, 29 Nov 2023 02:48:51 +0000
Message-ID: <270790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270790
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Gitlab should by default ship with KAS and have KAS enabled also by default.
https://docs.gitlab.com/ee/administration/clusters/kas.html

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install gitlab as documented https://nixos.wiki/wiki/Gitlab
2. Create a repo
3. Try to add a kubernetes cluster to a repo

### Expected behavior
It should bring up the registration wizard.

### Additional context
After enabling gitlab_kas through the configuration, i can see the "connect a cluster" wizard, but the GRPC connection is unavailable. I've tried every documented way, but there is neither the gitlab-kas executable shipping nor does it start a listener on tcp or unix sockets.

### Notify maintainers
@globin
@krav
@talyz
@yayayayaka
@yuka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.05 (Stoat), 23.05.4974.d2e4de209881`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270790
