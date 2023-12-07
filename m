From: "wkordalski" <wkordalski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lapce wrongly compiled
Date: Thu, 07 Dec 2023 21:38:20 +0000
Message-ID: <272771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272771
X-GitHub-Login: wkordalski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm using Lapce editor from `nixpkgs/nixos-unstable`. It provides Lapce 0.2.8.
However, Lapce thinks it is the nightly version.

```sh
$ lapce --version
Lapce-Nightly nightly
```

This has bad consequences like downloading nightly version of `lapce-proxy` when doing remote development. [And it does not work](https://github.com/NixOS/nixpkgs/issues/241955). Don't know if it is the case of mismatching versions of protocol between `lapce` and `lapce-proxy` or nightly version of `lapce-proxy` simply does not work.



### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Lapce
2. Run `lapce --version`

### Expected behavior

`lapce --version` should result in `Lapce-Stable 0.2.8`.

### Solution :grin: 

Lapce detects its version in a build script ([`lapce/lapce-core/build.rs`](https://github.com/lapce/lapce/blob/14534f4b054e6d93188a938a743d5ecbebb531c3/lapce-core/build.rs#L12)). It checks environment variable `RELEASE_TAG_NAME` (in compile-time), and uses it to obtain current version. In case the environment variable is unset, nightly version is assumed.

As I see, in [nixpkgs/pkgs/applications/editors/lapce/default.nix](https://github.com/NixOS/nixpkgs/blob/776664d0cf3903a79e379985e86e65620c781a6d/pkgs/applications/editors/lapce/default.nix), no such environment variable is set.

I haven't tested if such fix will fix the bug (as I don't know all the depths of Nix and the steps to make such fix and check if it helps are not trivial to me), but I feel that setting the env var should help :wink:

### Notify maintainers

@Eliot00 
@r-ryantm 
@SuperSamus 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20231127.8cfef69`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272771
