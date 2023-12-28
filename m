From: "padhia" <padhia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snowflake-connector-python has unneeded/missing dependencies
Date: Thu, 28 Dec 2023 14:55:00 +0000
Message-ID: <277348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277348
X-GitHub-Login: padhia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `snowflake-connector-python` has some incorrect/missing dependencies

#### Dependencies that are no longer needed:
1. pycryptodomex
2. oscrypto

#### Missing dependencies
1. urllib3
2. pandas (for a passthru optional-dependency)
3. pyarrow (for a passthru optional-dependency)

#### Missing passthru optional dependency:
```nix
pandas = [ pandas pyarrow ];
```

#### Patches that are no longer needed
`pyarrow` is now an optional dependency and is not pinned to any specific version, thus [this patch](https://github.com/NixOS/nixpkgs/blob/1d9898ebf7b7912c80eb4ed24a17bb1d08b34634/pkgs/development/python-modules/snowflake-connector-python/default.nix#L40-L52) can now be removed

### Steps To Reproduce
Steps to reproduce the behavior:
1. The package builds correctly with the proposed changes

### Expected behavior
The package should depend on only the listed dependencies

### Additional context
1. [Removed dependencies since 3.4.0](https://github.com/snowflakedb/snowflake-connector-python/releases/tag/v3.4.0)
2. [Replaced pyarrow with the vendored nanoarrow since 3.5.0](https://github.com/snowflakedb/snowflake-connector-python/releases/tag/v3.5.0)
3. [Optional dependencies to use with pandas feature](https://github.com/snowflakedb/snowflake-connector-python/blob/85d621c94bd1bfdda417ce5bcaeb71ae37a8d4b1/setup.cfg#L94)

### Notify maintainers
@r-ryantm 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari), 24.05.20231224.5f64a12`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(user): `""`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277348
