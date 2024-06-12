From: "jkxyz" <jkxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenSearch: opensearch-plugin: opensearch-cli: No such file or directory
Date: Wed, 12 Jun 2024 13:15:54 +0000
Message-ID: <319323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319323
X-GitHub-Login: jkxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

It's not currently possible to install plugins with OpenSearch.

With the `opensearch` and `opensearch-cli` packages installed, or with `services.opensearch.enable = true` in my NixOS config, I can't find any way to use the `opensearch-plugin` command.

Runnning `opensearch-plugin` in any context produces this error:

```
/nix/store/mvnkhkg2r37kmjks94zb62rxzj88xrif-opensearch-2.14.0/bin/.opensearch-plugin-wrapped: line 5: /nix/store/mvnkhkg2r37kmjks94zb62rxzj88xrif-opensearch-2.14.0/bin/opensearch-cli: No such file or directory
```

I've tried borrowing the `services.elasticsearch.plugins` option and duplicating the `esPlugin` function found [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/search/elasticsearch/plugins.nix) into a local config. But even in this context the `opensearch-plugin` executable produces an error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the `opensearch` and `opensearch-cli` packages or add `services.opensearch.enable = true` to NixOS config
2. Run `opensearch-plugin`

### Expected behavior
The program should run without error.

### Notify maintainers

@shyim

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3, NixOS, 24.05 (Uakari), 24.05.20240606.9b5328b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-21.11pre330462.2fa862644fc"`
 - nixpkgs: `/nix/store/x887lkxvgnrrcfgrzz351qhfvvrkm80x-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319323
