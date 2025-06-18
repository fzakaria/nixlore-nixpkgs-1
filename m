From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_5_4.perf
Date: Wed, 18 Jun 2025 19:40:45 +0000
Message-ID: <417935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417935
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

N/A

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/282574904

### Relevant log output

```console
util/parse-events-bison.c: In function 'parse_events_parse':
util/parse-events-bison.c:69:25: error: implicit declaration of function 'parse_events_lex'; did you mean 'parse_events_name'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   69 | #define yylex           parse_events_lex
      |                         ^~~~~~~~~~~~~~~~
util/parse-events-bison.c:1301:16: note: in expansion of macro 'yylex'
 1301 |       yychar = yylex (&yylval, &yylloc, scanner);
      |                ^~~~~
  CC       util/cpumap.o
util/parse-events.y:291:18: error: passing argument 1 of 'snprintf' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  291 |         snprintf(&pmu_name, 128, "%s-%s", $1, $3);
      |                  ^~~~~~~~~
      |                  |
      |                  char (*)[128]
In file included from /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/features.h:511,
                 from /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/stdio.h:28,
                 from util/parse-events.y:12:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:65:1: note: expected 'char *' but argument is of type 'char (*)[128]'
   65 | __NTH (snprintf (char *__restrict __s, size_t __n,
      | ^~~~~
util/parse-events.y:441:18: error: passing argument 1 of 'snprintf' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  441 |         snprintf(&sys_name, 128, "%s-%s", $1, $3);
      |                  ^~~~~~~~~
      |                  |
      |                  char (*)[128]
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/stdio2.h:65:1: note: expected 'char *' but argument is of type 'char (*)[128]'
   65 | __NTH (snprintf (char *__restrict __s, size_t __n,
      | ^~~~~
util/parse-events.y:442:24: error: assignment to 'char *' from incompatible pointer type 'char (*)[128]' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  442 |         tracepoint.sys = &sys_name;
      |
```

### Additional context

Tracking: #388196

### System metadata

Hydra

### Notify maintainers

@tobim

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417935
