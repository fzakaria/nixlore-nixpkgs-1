From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/homebox: services.homebox.settings' is not of type `attribute set of string'
Date: Sat, 15 Mar 2025 04:46:10 +0000
Message-ID: <390015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390015
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When settings the services.homebox.settings using the default example, it gives the error
```
error: A definition for option `services.homebox.settings' is not of type `attribute set of string'. Definition values:
┃        - In `/nix/store/vawkv67jxh8kl4flrqgpcsmn9inqgvjv-source/flake.nix':
┃            ''
┃              HBOX_STORAGE_DATA = "/var/lib/homebox/data";
┃              HBOX_STORAGE_SQLITE_URL = "/var/lib/homebox/data/homebox.db?_pragma=busy_timeout=999&_pragma=journal_mode=WAL&_fk=1";
┃              HBOX_OPTIONS_ALLOW_REGISTRATION = "false";
┃              HBOX_MODE = "production";
┃            ...

```

### Steps to reproduce

Put in any nixos nix file: 
```

              services.homebox = {
                enable = true;
                settings = ''
                  HBOX_STORAGE_DATA = "/var/lib/homebox/data";
                  HBOX_STORAGE_SQLITE_URL = "/var/lib/homebox/data/homebox.db?_pragma=busy_timeout=999&_pragma=journal_mode=WAL&_fk=1";
                  HBOX_OPTIONS_ALLOW_REGISTRATION = "true";
                  HBOX_MODE = "production";
                '';
              };
```

### Expected behaviour

builds successfully 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/szfi0xd0cwdaldhkp8vlgi7jfv662nmd-stdenv-linux
copying path '/nix/store/szfi0xd0cwdaldhkp8vlgi7jfv662nmd-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6, NixOS, 24.11 (Vicuna), 24.11.20250313.cdd2ef0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/etc/nixPath`
```

### Notify maintainers

@PatrickDaG 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390015
