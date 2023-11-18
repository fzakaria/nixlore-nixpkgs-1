From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix run nixpkgs#iconv errors on aarch64-darwin
Date: Sat, 18 Nov 2023 15:17:52 +0000
Message-ID: <268318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268318
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On aarch64-darwin, `nixpkgs#iconv` works fine in a nix shell but errors with `nix run`.

### Steps To Reproduce

```console
$ nix shell nixpkgs#iconv -c iconv --version
iconv (GNU libiconv 1.11)
Copyright (C) 2000-2006 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
Written by Bruno Haible.
$
$ nix run nixpkgs#iconv -- --version
error: unable to execute '/nix/store/cdw9nfdj4a1k8k450pgsm4hr2pgb716x-libiconv-50/bin/libiconv': No such file or directory
```

The fix might be as simple as renaming the expected binary (in which case I'd be happy to make a PR):

```console
$ ls -l /nix/store/2plpk8wqkcm63gg0fyahc59qxxfqn1s5-libiconv-50/bin/
total 76
-r-xr-xr-x 2 root nixbld 74432 Dec 31  1969 iconv
```

### Expected behavior

Was hoping to be able to run iconv with `nix run`.

### Notify maintainers

None listed at https://github.com/NixOS/nixpkgs/blob/87c6a971de5f190405c62946fd3cef768ca518f2/pkgs/development/libraries/libiconv/default.nix

@reckenrode may be the most recent touch via git blame (sorry, I know you're busy).

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.0.0, macOS 14.0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(n8henrie): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/wzr2makc1ww4h82qj9rgpg8ij5am0w40-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268318
