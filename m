From: "Keyruu" <Keyruu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kanidm can't read secrets from /run/secrets
Date: Tue, 19 Nov 2024 19:36:17 +0000
Message-ID: <357370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357370
X-GitHub-Login: Keyruu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`services.kanidm` can't read from /run/secrets. This is an issue when you try to use `services.kanidm.provision` and specify `adminPasswordFile`, `idmAdminPasswordFile` or any OAuth2 `basicSecretFile`. The systemd service will throw a `No such file or directory` error.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Enable `services.kanidm.enableServer` and configure it
2. Enable `services.kanidm.provision.enable` and provide `services.kanidm.provision.adminPasswordFile` and/or `services.kanidm.provision.idmAdminPasswordFile` with a file from `/run/secrets` like with sops-nix.
3. The service can't start now.

## Expected behavior

The service should start and be able to read from the provided file paths

## Additional context

The service should either provide an option to let the user provide addition `BindReadOnlyPaths` or should automatically add the paths you provide in the config.

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/hfz1qqd0z8amlgn8qwich1dvkmldik36-source`

## Notify maintainers

@Flakebi 
@oddlama 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357370
