From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Sat, 12 Jul 2025 13:33:22 +0000
Message-ID: <424594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Mastodon module provides an extensive abstraction over the [Mastodon configuration interface](https://docs.joinmastodon.org/admin/config/). This makes it harder for people to migrate their Mastodon instance to NixOS, as basically for each setting they have to find the corresponding NixOS option. Also maintaining this abstraction is a burden, and while the module seems to have gotten a lot of more users over the years, the amount of maintainers didn't really increase.

I'd propose to convert as many options to their official names as possible. In the spirit of [RFC0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) I'd build a `settings` and a `secrets` interface to do that. This would allow us to convert around 35 (marked with `x`) of the currently 54 options to a name that is documented by upstream.
```
  services.mastodon.enable
  services.mastodon.enableUnixSocket
  services.mastodon.package
x services.mastodon.activeRecordEncryptionDeterministicKeyFile
x services.mastodon.activeRecordEncryptionKeyDerivationSaltFile
x services.mastodon.activeRecordEncryptionPrimaryKeyFile
  services.mastodon.automaticMigrations
  services.mastodon.configureNginx
  services.mastodon.database.createLocally
x services.mastodon.database.host
x services.mastodon.database.name
x services.mastodon.database.passwordFile
x services.mastodon.database.port
x services.mastodon.database.user
x services.mastodon.elasticsearch.host
x services.mastodon.elasticsearch.passwordFile
x services.mastodon.elasticsearch.port
x services.mastodon.elasticsearch.prefix
x services.mastodon.elasticsearch.preset
x services.mastodon.elasticsearch.user
x services.mastodon.extraConfig
x services.mastodon.extraEnvFiles
  services.mastodon.group
x services.mastodon.localDomain
  services.mastodon.mediaAutoRemove.enable
  services.mastodon.mediaAutoRemove.olderThanDays
  services.mastodon.mediaAutoRemove.startAt
x services.mastodon.otpSecretFile
x services.mastodon.redis.enableUnixSocket (through REDIS_URL)
  services.mastodon.redis.createLocally
x services.mastodon.redis.host
x services.mastodon.redis.passwordFile
x services.mastodon.redis.port
x services.mastodon.secretKeyBaseFile
  services.mastodon.sidekiqPort
  services.mastodon.sidekiqProcesses
  services.mastodon.sidekiqProcesses.<name>.jobClasses
  services.mastodon.sidekiqProcesses.<name>.threads
  services.mastodon.sidekiqThreads
x services.mastodon.smtp.authenticate (through SMTP_PASSWORD)
  services.mastodon.smtp.createLocally
x services.mastodon.smtp.fromAddress
x services.mastodon.smtp.host
x services.mastodon.smtp.passwordFile
x services.mastodon.smtp.port
x services.mastodon.smtp.user
  services.mastodon.streamingProcesses
x services.mastodon.trustedProxy
  services.mastodon.user
x services.mastodon.vapidPrivateKeyFile
x services.mastodon.vapidPublicKeyFile
x services.mastodon.webPort
x services.mastodon.webProcesses
x services.mastodon.webThreads
```
Other benefits I see:
- Pointing out inconsistencies with upstream docs gets easier
- It actually gets harder to add a secret in `extraConfig`/`settings` as it's checked by an assertion now.

What stays the same:
- We can still type-check settings as numbers, bools and lists (comma-separated)

Cons:
- Every existing user has to rewrite their config, but will be guided by good error messages from `mkRenamedOptionModule`
- We loose our bundling of different components, for example Redis config will live in both `services.mastodon.redis` as well as `services.mastodon.settings`
- We loose a little bit of expressiveness for list types. The only example I see is `EMAIL_DOMAIN_ALLOWLIST` which is separated by `|` instead of commas, so we would need to expose that as a string and not as a list

This would be too much to do in a single PR, so I'd do that iteratively. For now I only migrated `LOCAL_DOMAIN` and `SECRET_KEY_BASE`.

What do you think? Pinging the people that contributed to the module in the past: @SuperSandro2000 @Izorkin @Ma27

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424594
base-commit: dbe795129f70da655fa227180b9ca052a8fff0c0
