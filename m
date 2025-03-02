From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dendrite: dendrite.yaml: sync_api.search.enable should be sync_api.search.enabled
Date: Sun, 02 Mar 2025 10:02:48 +0000
Message-ID: <386340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386340
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

In `/run/dendrite/dendrite.yaml` the configuration setting `services.dendrite.settings.sync_api.search.enable` translates to:
```
$ sudo grep -A5 sync_api /run/dendrite/dendrite.yaml
sync_api:
  database:
    connection_string: postgresql://dendrite:@/dendrite?sslmode=disable
  search:
    enable: true
    index_path: /var/lib/dendrite/searchindex
```
`enable` should be `enabled` as per https://element-hq.github.io/dendrite/installation/manual/configuration


### Steps to reproduce

Set `services.dendrite.settings.sync_api.search.enable = true;`

In `/run/dendrite/dendrite.yaml` observe `sync_api` `search` `enable: true`

`/var/lib/dendrite/searchindex` is not created.

Matrix client returns error when try to search.

### Expected behaviour

Expect search to work (and `/var/lib/dendrite/searchindex` to be created)

### Additional context

I replaced `enable: true` with `enabled: true` by hand as per https://element-hq.github.io/dendrite/installation/manual/configuration to verify.

I tried to patch `nixos/modules/services/matrix/dendrite.nix` but failed.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.3, NixOS, 25.05 (Warbler), 25.05.20250302.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.1`
 - nixpkgs: `/nix/store/idjr9fc3al9rkx3fl5z7n65x78hryhdh-source`

### Notify maintainers

@ma27
@fadenb
@mguentner
@ralith
@dandellion
@nickcao
@teutat3s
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
GitHub: https://github.com/NixOS/nixpkgs/issues/386340
