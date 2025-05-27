From: "selkie-diligent" <selkie-diligent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sourcehut: nginx integration cannot find static files
Date: Tue, 27 May 2025 22:27:35 +0000
Message-ID: <411553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411553
X-GitHub-Login: selkie-diligent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

With https://github.com/NixOS/nixpkgs/pull/404203 the nginx integration cannot find many static files like the css files, logo.svg and linelight.js.

### Steps to reproduce

Enable sourcehut with at least one service (meta) and also the nginx integration.

### Expected behaviour

Nginx should find the static files.

### Screenshots

_No response_

### Relevant log output

```console
[error] 953082#953082: *1605 open() "/nix/store/lhrz2q6904g8fa4vqfy8yxn7b32yh8bv-python3.12-gitsrht-0.88.10/lib/python3.12/site-packages/git.sr.ht/static/git.sr.ht/main.min.d91d8272.css" failed (2: No such file or directory),

[error] 928695#928695: *5771 open() "/nix/store/8ikg2pc3sq1rabx91nnmncphd12cibaf-python3.12-metasrht-0.72.11/lib/python3.12/site-packages/meta.sr.ht/static/logo.svg" failed (2: No such file or directory),
```

### Additional context

I fixed the issue with the css-files like this

```
services.nginx.virtualHosts = lib.listToAttrs (lib.map (srv: { name = "${srv}.${cfg.settings."sr.ht".global-domain}"; value = { locations."/static".root = lib.mkForce "${cfg.${srv}.package}/share/sourcehut"; }; }) srvs);
```

but some issues remain.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62-hardened1, NixOS, 25.05 (Warbler), 25.05.20250522.55d1f92`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source`

### Notify maintainers


@tomberek @nessdoor @christoph-heiss 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411553
