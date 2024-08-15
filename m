From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: awscli2
Date: Thu, 15 Aug 2024 00:55:09 +0000
Message-ID: <334730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334730
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

On current master, awscli2 fails due to failing tests.
```
$ git rev-parse origin/master
56838849131f63999fd2afe5fb629c7a680ff405
$ nix -L build .?ref=56838849131f63999fd2afe5fb629c7a680ff405#awscli2 --no-link
```
1. build *X*

### Build log
```
$ nix log .?ref=56838849131f63999fd2afe5fb629c7a680ff405#awscli2 |
```
Log here: https://gist.github.com/Fuuzetsu/9577fc4594aa6ed654fa500d84c6b293

The failing test is
```
FAILED tests/unit/customizations/cloudtrail/test_validation.py::TestSha256RSADigestValidator::test_validates_digests - ValueError: key_size must be at least 1024-bits.
```
### Notify maintainers

@bhipple @davegallant @bryanasdev000 @devusb @anthonyroussel

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[shana@aya:~/programming/nixpkgs]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11.git.0039426728da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334730
