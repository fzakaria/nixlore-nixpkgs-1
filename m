From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gdal
Date: Thu, 19 Dec 2024 04:11:52 +0000
Message-ID: <366421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366421
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. on current *release-24.11* (ffd5f08b3ac7ad0377a3bd8bdc18c61d9b2f95f6)
2. `nix build --log-format multiline --no-link --print-out-paths --print-build-logs -f . mysql-workbench`
3. *roll some dice*

## Build log

https://hydra.nixos.org/build/282318682/nixlog/1

## Additional context

The tests in the build log seem to be flakey.

prior assumption that turns out to be wrong
The tests for "ogcapi" (no idea what that is) are failing with a connection reset.
This only happens with the *mysql-workbench* derivation, gdal itself builds fine.
My sysadmin senses started tingling and my first thought turned out to be correct:
```patch
diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index b33641a3442a..1ee2900f875b 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -249,6 +249,8 @@ stdenv.mkDerivation (finalAttrs: {
   preCheck = ''
     pushd autotest

+    substituteInPlace gdrivers/ogcapi.py --replace-fail "127.0.0.1" "localhost"
+
     export HOME=$(mktemp -d)
     export PYTHONPATH="$out/${python3.sitePackages}:$PYTHONPATH"
     export GDAL_DOWNLOAD_TEST_DATA=OFF
```
Or to be more precise, I replaced it with `[::1]` and it worked, then tried localhost, and it still worked.
I **assume** that something is *binding* to `localhost` which prefers IPv6 in the test environment while the tests assume IPv4.
I'll check with upstream in a second (preliminary searches show no issues of that sort yet, and the code in question is still on *master*), hence no pull request yet.
So the plan is to prepare the PR for upstream, then use `git format-patch` and a comment to reference the upstream PR to provide the changes for NixOS without *substitute* hackery.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1-pre20241019-0d55205
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/88n5qir0sy8lw0xdlrsz3dvy0rdym77y-lix-2.91.1-pre20241019-0d55205/share`
 - nixpkgs: `/nix/store/sqmn1ky3k66661h32djyjvsr8l99330z-source`

## Notify maintainers

- @MarcWeber
- @dotlambda

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366421
