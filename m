From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/anki-sync-server: do not use unqualified 'cat' in execStart script
Date: Sat, 13 Jan 2024 12:27:11 +0000
Message-ID: <280720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280720
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Using cat relies on coreutils (or equivalent) being in $PATH, which is not always true.
We could write ${pkgs.coreutils}/bin/cat but in this case we can get by with the 'read' builtin

While here, cleanup a bit to avoid the x/bin/x patterns we can easily avoid:
 - use lib.getExe for anki-sync-server
 - use writeShellScript instead of writeShellScriptBin

FWIW test passed locally and here's the generated config associated:
```
#!/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash
# When services.anki-sync-server.users.passwordFile is set,
# each password file is passed as a systemd credential, which is mounted in
# a file system exposed to the service. Here we read the passwords from
# the credential files to pass them as environment variables to the Anki
# sync server.
read -r pass < "${CREDENTIALS_DIRECTORY}/"'passfileuser'
export SYNC_USER2='passfileuser':"$pass"

# For users where services.anki-sync-server.users.password isn't set,
# export passwords in environment variables in plaintext.
export SYNC_USER1='user':'password'
exec /nix/store/x6bw21bq81wi0vcs4qgp7nq1hz83nh7r-anki-sync-server-23.12.1/bin/anki-sync-server
```
(I was bitten by this because of my systemd.confinement setup -- truth to be told I wanted to get rid of bash as well so I ended up skipping all of this and directly using an EnvironmentFilie so I don't really care either way, but might as well fix the dependency on path)

cc @telotortium

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/280720
base-commit: 226636176d4f00781d4c2475b99b3dff6c58ae16
