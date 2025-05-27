From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/stalwart-mail: webadmin improperly configured
Date: Tue, 27 May 2025 09:54:41 +0000
Message-ID: <411351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411351
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I'm unable to login into the stalwart webadmin because of a mismatching version:

![Image](https://github.com/user-attachments/assets/41ca0c71-6158-4e80-87a9-db2fdff227ba)

This appears to happen because config for the webadmin is incorrectly using the wrong path. The NixOS module is configuring `config.webadmin.resource`, while it should be `webadmin.resource`.
See https://github.com/stalwartlabs/stalwart/blob/main/UPGRADING.md#upgrading-from-v010x-to-v0110

This is only showing up now because stalwart updated recently, and therefore it downloaded the new webadmin version.

### Steps to reproduce

Restart stalwart and/or update webadmin through the webadmin

(Restarting worked for me because I restarted the whole server and `/tmp` got deleted)

### Expected behaviour

The webadmin should use the stalwart-mail.webadmin package, as was clearly intended by the module

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05.20250516.2e1496b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/zyyy0klbpllgzqcvgzqbcl1rz39q3x72-source`

### Notify maintainers

@happysalada 
@pacien 
@onny 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/411351
