From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Sat, 08 Feb 2025 01:05:25 +0000
Message-ID: <380249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Umami (closes #172063)

I've taken the same approach as @jlesquembre, but improved on it to run migrations automatically when Umami is started. I've also solved the problem with upstream making HTTP requests to get GeoCities during the build process by pinning it to a specific revision when updating (see update script).

As for some pesky details:
- Umami needs the database variant to be defined at build time since it uses different schema definitions for postgres and mysql, so I make it an argument to the derivation, which is override-able from a future module.
- Likewise, the environment variables `COLLECT_API_ENDPOINT` and `TRACKER_SCRIPT_NAME` pose a challenge as they are read during build time. Upstream's docker image goes around this by adding a [middleware file](https://github.com/umami-software/umami/blob/v2.15.1/docker/middleware.js) for this to happen at runtime, but I decided against that since it would (slightly) reduce performance, it doesn't take that long to rebuild umami (~2 min on my laptop), and it probably is a niche feature. Additionally, if done at runtime, setting `COLLECT_API_ENDPOINT` would require changing a file in the derivation, so we would have to perform some hacks to do that.
- While I've tested the PostgreSQL variant successfully, ~~I could not test MySQL~~ since I used MariaDB and there seems to be an [upstream issue with one of the migrations](https://github.com/umami-software/umami/issues/2645). ~~I might try again in the next few days.~~ **EDIT:** MySQL works fine; MariaDB doesn't, but that's a problem upstream.

Example to override build arguments:
```nix
pkgs.umami.override {
  databaseType = "mysql";
  collectApiEndpoint = "/api/alternate-send",
  trackerScriptNames = [ "tracker.js" "tracker2.js" ],
}
```
I've tested this with a clean database (PostgreSQL) and **it seems to work perfectly**. I will try it in my production deployment in the next few days and perhaps do a module as well. **EDIT:** Has been in production for a while, working fine.

Previous attempts (pinging relevant people so they can chime in):
Closes #371889 @elikoga @GiggleSquid
Closes #372220 @jlesquembre

Feedback/testing is very much appreciated. In theory, the only thing necessary to run this is to set `DATABASE_URL` and then run `result/bin/umami-server`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380249
base-commit: 6003e01372f05bde638aa0cf09cfb37e730aee1d
