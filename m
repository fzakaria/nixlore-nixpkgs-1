From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix/nixos randomly loosing access to /dev/null
Date: Tue, 06 Feb 2024 10:17:24 +0000
Message-ID: <286716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286716
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nix-build`, `nix-env`, `nixos-rebuild` randomly loosing access to `/dev/null`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixos.hello`
2. or `nix-build '<nixpkgs>' -A hello`
3. or `nixos-rebuild switch`

### Expected behavior
package should be built/installed

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.
```
error: build of '/nix/store/gpsdv7dvr5gwmj73nph9fv2pidq2ibs2-vigra-unstable-2022-01-11.drv' on 'ssh://nix-builder@192.168.0.22' failed: builder for '/nix/store/gpsdv7dvr5gwmj73nph9fv2pidq2ibs2-vigra-unstable-2022-01-11.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 109: /dev/null: Permission denied
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 111: /dev/null: Permission denied
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 128: /dev/null: Permission denied
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 109: /dev/null: Permission denied
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 111: /dev/null: Permission denied
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 128: /dev/null: Permission denied
       > /nix/store/gczmm06wzciqvj36n0kbv3fx9jxl5mcj-cmake-3.27.7/nix-support/setup-hook: line 2: $1: unbound variable
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 128: /dev/null: Permission denied
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 109: /dev/null: Permission denied
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 111: /dev/null: Permission denied
       For full logs, run 'nix log /nix/store/gpsdv7dvr5gwmj73nph9fv2pidq2ibs2-vigra-unstable-2022-01-11.drv'.
error: builder for '/nix/store/gpsdv7dvr5gwmj73nph9fv2pidq2ibs2-vigra-unstable-2022-01-11.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 109: /dev/null: Permission denied
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 111: /dev/null: Permission denied
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 128: /dev/null: Permission denied
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 109: /dev/null: Permission denied
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 111: /dev/null: Permission denied
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 128: /dev/null: Permission denied
       > /nix/store/gczmm06wzciqvj36n0kbv3fx9jxl5mcj-cmake-3.27.7/nix-support/setup-hook: line 2: $1: unbound variable
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 128: /dev/null: Permission denied
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 109: /dev/null: Permission denied
       > /nix/store/kv5wkk7xgc8paw9azshzlmxraffqcg0i-stdenv-linux/setup: line 111: /dev/null: Permission denied
       For full logs, run 'nix log /nix/store/gpsdv7dvr5gwmj73nph9fv2pidq2ibs2-vigra-unstable-2022-01-11.drv'.
error: 1 dependencies of derivation '/nix/store/ffl3f46zsl2qmdx08l2v9frsmsg3wrhq-enblend-enfuse-unstable-2022-03-06.drv' failed to build
error: 2 dependencies of derivation '/nix/store/38bv0y86kp2g3ly1ywlizhvzi3lb3a1z-hugin-2022.0.0.drv' failed to build
```
```
/nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 111: /dev/null: Permission denied
/nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 128: /dev/null: Permission denied
/nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 109: /dev/null: Permission denied
/nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 111: /dev/null: Permission denied
/nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 128: /dev/null: Permission denied
/nix/store/01nygk9550khsba4msxd751bvgs8jj23-pkg-config-wrapper-0.29.2/nix-support/setup-hook: line 87: $1: unbound variable
/nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 128: /dev/null: Permission denied
/nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 109: /dev/null: Permission denied
/nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 111: /dev/null: Permission denied
error: build of '/nix/store/dmwj6l1ipj1ibg8vhfik71pnpwx1jzm2-postgresql-15.5.drv' on 'ssh://nix-builder@192.168.0.22' failed: builder for '/nix/store/dmwj6l1ipj1ibg8vhfik71pnpwx1jzm2-postgresql-15.5.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 109: /dev/null: Permission denied
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 111: /dev/null: Permission denied
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 128: /dev/null: Permission denied
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 109: /dev/null: Permission denied
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 111: /dev/null: Permission denied
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 128: /dev/null: Permission denied
       > /nix/store/01nygk9550khsba4msxd751bvgs8jj23-pkg-config-wrapper-0.29.2/nix-support/setup-hook: line 87: $1: unbound variable
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 128: /dev/null: Permission denied
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 109: /dev/null: Permission denied
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 111: /dev/null: Permission denied
       For full logs, run 'nix log /nix/store/dmwj6l1ipj1ibg8vhfik71pnpwx1jzm2-postgresql-15.5.drv'.
error: builder for '/nix/store/dmwj6l1ipj1ibg8vhfik71pnpwx1jzm2-postgresql-15.5.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 109: /dev/null: Permission denied
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 111: /dev/null: Permission denied
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 128: /dev/null: Permission denied
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 109: /dev/null: Permission denied
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 111: /dev/null: Permission denied
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 128: /dev/null: Permission denied
       > /nix/store/01nygk9550khsba4msxd751bvgs8jj23-pkg-config-wrapper-0.29.2/nix-support/setup-hook: line 87: $1: unbound variable
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 128: /dev/null: Permission denied
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 109: /dev/null: Permission denied
       > /nix/store/bknngadwym46j65qs14ic2w79rpav888-stdenv-linux/setup: line 111: /dev/null: Permission denied
       For full logs, run 'nix log /nix/store/dmwj6l1ipj1ibg8vhfik71pnpwx1jzm2-postgresql-15.5.drv'.
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.3, NixOS, 23.11 (Tapir), 23.11.4048.382debecd3aa`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"alien, android-nixpkgs, nixgl, nixos-23.11-small, nixpkgs1809-18.09-small, nixpkgs2003-20.03-small, nixpkgs2009-20.09-small, nixpkgs2105-21.05-small, nixpkgs2111-21.11-small, nixpkgs2205-22.05-small, nixpkgs2211-22.11-small, nixpkgs2305-23.05-small, nixpkgs2311-23.11-small, nixpkgsmaster, nixpkgsunstable, nur"`
 - channels(sss): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286716
