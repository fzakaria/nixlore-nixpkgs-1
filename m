From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bash: unable to set locale when run with "ignore environment" on Linux
Date: Tue, 12 Mar 2024 20:26:50 +0000
Message-ID: <295411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295411
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When `bash` is started with an empty environment, eg using `nix develop -i` or `nix shell -i`, it's unable to find any non-built in locales. Setting `LC_ALL` always produces a warning. The variable is set and therefore is used by child processes, but `bash` itself is unable to change its locale to match the value of `LC_ALL`.

This means that any devShell that sets `LC_ALL` (for consistency) will always produce a spurious and therefore annoying warning when it's started with `-i`.

The problem doesn't happen with `LANG` because this goes through a different code path in `bash`.

### Steps To Reproduce

Start a shell using:
```
$ nix shell -i nixpkgs#bash
```
Then,
```
$ locale -a | grep en_US.utf8
en_US.utf8
$ echo $LOCALE_ARCHIVE
/run/current-system/sw/lib/locale/locale-archive
$ export LC_ALL=en_US.utf8
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.utf8): No such file or directory
```
### Expected behaviour

`bash` should be able to find locales when started with `-i`. Setting `LC_ALL` should not produce a warning.

### Additional context

The problem seems to be that the locale archive used by `bash` is determined at startup, and setting the `LOCALE_ARCHIVE` variable later has no effect on `bash` itself. This in turn is probably due to the behaviour of `glibc` but I haven't verified that.

Using `-i -k LOCALE_ARCHIVE` avoids the problem on NixOS, but there doesn't seem to be an easy workaround on other Linux systems, since `LOCALE_ARCHIVE` won't be set in a non-nix calling shell.

I understand from the [locales section](https://nixos.org/manual/nixpkgs/stable/#locales) in the nixpkgs manual that

> the reason [setting `LOCALE_ARCHIVE`] is not the default … is the relatively large (a hundred MiB) size of the full set of locales

However, now that we have the relatively-small `glibcLocalesUtf8` package available perhaps this could be revisited for `bash`.

### Notify maintainers

@dtzWill

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.76, NixOS, 24.05 (Uakari), 24.05pre594677.3030f185ba6a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(user): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `$HOME/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295411
