From: "martinvonwittich" <martinvonwittich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker: missing manpages
Date: Mon, 25 Nov 2024 20:37:20 +0000
Message-ID: <359107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359107
X-GitHub-Login: martinvonwittich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I've enabled Docker in my `configuration.nix`:

```
  virtualisation.docker = {
    enable = true;
  }
```

It works, but there are no manpages available:

```
root@desktop ~ # man -k docker
docker: nothing appropriate.
root@desktop ~ # man docker
No manual entry for docker
root@desktop ~ # man docker-run
No manual entry for docker-run
```

Just to be sure, I also tried adding `docker` to my `environment.systemPackages`, but that didn't change anything.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Enable docker via `virtualisation.docker.enable = true;` in `configuration.nix`.
2. Try to read a Docker manpage, e.g. `man docker`

## Expected behavior

Manpages should be available.

## Metadata

```
martin@desktop ~ % nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.8, NixOS, 24.05 (Uakari), 24.05.20241116.e8c38b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ly4s3hw35dd1c2vsd694y2715pc1d2c1-source`
```

## Notify maintainers

@offlinehacker @vdemeester @periklis @teutat3s 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359107
