From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openldap: test failure on darwin x86_64
Date: Fri, 10 Jan 2025 06:55:28 +0000
Message-ID: <372569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372569
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Cannot build `openldap-2.6.9` on darwin x86_64 due to test failure:

```text
test failed - provider and consumer databases differ
Failed test018-syncreplication-persist for mdb after 124 seconds
```

## Steps To Reproduce

```text
nix-shell -p openldap
```

## Expected behavior

The package should build on macOS 13 (x86_64).

## Screenshots

```text
error: builder for '/nix/store/2apgqs8ykdx0y1yf6mhisqxmzra4925g-openldap-2.6.9.drv' failed with exit code 2;
       last 25 log lines:
       > Using ldapsearch to read all the entries from the provider...
       > Using ldapsearch to read all the entries from the consumer...
       > Filtering provider results...
       > Filtering consumer results...
       > Comparing retrieved entries from provider and consumer...
       > Stopping the provider, sleeping 10 seconds and restarting it...
       > Using ldapsearch to check that provider slapd is running...
       > Waiting 5 seconds for slapd to start...
       > Waiting 7 seconds for consumer to reconnect...
       > Using ldapmodify to modify provider directory...
       > Using ldappasswd to change some passwords...
       > Waiting 7 seconds for syncrepl to receive changes...
       > Using ldapsearch to read all the entries from the provider...
       > Using ldapsearch to read all the entries from the consumer...
       > Filtering provider results...
       > Filtering consumer results...
       > Comparing retrieved entries from provider and consumer...
       > test failed - provider and consumer databases differ
       > >>>>> 00:27:38 Failed   test018-syncreplication-persist for mdb after 124 seconds
       > (exit 1)
       > make[2]: *** [Makefile:319: mdb-yes] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-openldap-2.6.9.drv-0/openldap-2.6.9/tests'
       > make[1]: *** [Makefile:286: test] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-openldap-2.6.9.drv-0/openldap-2.6.9/tests'
       > make: *** [Makefile:297: test] Error 2
       For full logs, run 'nix log /nix/store/2apgqs8ykdx0y1yf6mhisqxmzra4925g-openldap-2.6.9.drv'.
```

## Additional context

Build performed on `staging-next`.

`openldap` builds correctly on macOS 14 (darwin aarch64) and linux.

## Metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.7.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.22.1`
 - nixpkgs: `/nix/store/qdrxhlbbz4cyyl9saw639fbh3dbmhi0w-source`

## Notify maintainers

@dasJ
@Conni2461
@helsinki-Jo

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372569
