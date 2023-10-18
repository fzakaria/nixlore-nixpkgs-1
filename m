From: "will" <will@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cc-wraper (i.e. when you use clang) broken on darwin
Date: Wed, 18 Oct 2023 13:25:43 +0000
Message-ID: <261833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261833
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I think https://github.com/NixOS/nixpkgs/pull/245282 broke `clang` on darwin.

The `mktemp --tmpdir cc-params.XXXXXX` command comes after `PATH="$path_backup"` which removes coreutils from the path. So the `mktemp` used here is the bsd one that ships with mac, which does not have `--tempdir`

Perhaps just `-t` would work, even though it's marked as deprecated in the manpage for the coreutils version. I don't know.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix run nixpkgs#clang

```
❯ nix run nixpkgs#clang
mktemp: illegal option -- -
usage: mktemp [-d] [-q] [-t prefix] [-u] template ...
       mktemp [-d] [-q] [-u] -t prefix
```

### Expected behavior

```
❯ clang
clang: error: no input files
```

### Notify maintainers

@reckenrode
@Ericson2314 
@amjoseph-nixpkgs

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(will): `"home-manager, nixpkgs, unstable"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/will/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261833
