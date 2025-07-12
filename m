From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/meilisearch: generic settings; handle secrets better. + fix racy test
Date: Sat, 12 Jul 2025 01:25:51 +0000
Message-ID: <424481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424481
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR creates the option `services.meilisearch.settings` (as per [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)) and moves all Meilisearch configuration to that free-form TOML option, with two exceptions:

- `services.meilisearch.listenAddress` and `services.meilisearch.listenPort` have *not* been merged into `services.meilisearch.settings.http_addr`, because Misskey (+ Sharkey) won't like that. [They need `host` and `port` separately](https://github.com/NixOS/nixpkgs/blob/6017db9d735aaebac206dd593d571fb9adaaf73c/nixos/modules/services/web-apps/misskey.nix#L304-L306) (and also `ssl` as a separate bool! wtf??); this is completely arbitrary [and they really do just merge them into a single URL](https://activitypub.software/TransFem-org/Sharkey/-/blob/05a499ac55f13d654453eb3419ddae2c8eab1a34/packages/backend/src/GlobalModule.ts#L48), so there's *no good reason* why they are separate like this. But i didn't feel like solving that issue today. Besides, having `services.meilisearch.listenPort` can be useful for reverse proxy setups so you don't have to specify the port multiple times or create your own option; you can just use the one that already exists.

- `services.meilisearch.masterKeyEnvironmentFile` has, of course, *not* been merged into `services.meilisearch.settings`. I have, however, changed it into `services.meilisearch.masterKeyFile`, which no longer needs the env prefix. We now load this file using `LoadCredential=` and substitute the config file with it.

Additionally, while i was managing secrets, i noticed that there are some SSL-related secrets in the meilisearch config. These already take paths; their schema is *perfect*, so we don't need an "out-of-band" option to specify them, but they are now transformed such that they go through `LoadCredential=` and Meilisearch only receives paths in the credentials directory.

You couldn't specify those secrets before. But now you can. Yay!

I also made sure you can't set `services.meilisearch.settings.master_key` the naive way: all secrets in the config *have* to be specified with a path (and `master_key` gets special out-of-band treatment because it has the wrong schema in the main section)

---

The NixOS manual chapter for meilisearch previously states that "the snapshot feature is not yet configurable from the module". It is now configurable, so i removed that section. I'm not quite sure where the identifier should redirect; i just made it point to the one above it for now.

I have *not* made any release note entry yet, because my intention is that all my changes are backwards-compatible, so i don't consider this a "major" change worthy of a release notes entry. Besides the two exceptions noted earlier that haven't been moved into `services.meilisearch.settings`, every other option that existed *has* been merged seamlessly with renames.

However, the new effective config is not necessarily *identical* to what was there before: `max_index_size` and `http_payload_size_limit` have defaults that aren't exactly the same as what the module previously defines. If you set either of these already, your definition will be respected. Previously, `services.meilisearch.payloadSizeLimit` *did not actually do anything*.  It simply didn't configure meilisearch at all. In this PR, i chose to make it a `mkRenamedOptionModule` that *does* apply its value to `services.meilisearch.settings.http_payload_size_limit`, since if you set it, you surely wanted it to apply. `services.meilisearch.maxIndexSize` *did* previously apply its value, but what's changed is that the *default* value is no longer set in our module (nor is the default value for `http_payload_size_limit`). They are kinda, meh, whatever? They're max size limits. The upstream defaults are fine. If you set them, nothing changes, but if you didn't set them, the new effective defaults are technically different.

---

By default, in upstream code, the `db_path`, `dump_dir`, and `snapshot_dir` options are set to some path relative to the working directory. Because of this default behaviour, i've set `WorkingDirectory=` in the service definition to the state directory; this way, the "default" paths for these features are placed in the state directory. The default paths would previously be relative to the root directory (so, duh, of course snapshots didn't work if it tries to write to `/snapshots`). Now with the working directory, snapshots should work fine out of the box even without any configuration. (because the default path is actually writable)

Previously, we had set `db_path` and `dump_dir` to the absolute paths `/var/lib/meilisearch` and `/var/lib/meilisearch/dumps`. I've preserved these values exactly, and i've *also* set the default value of `snapshot_dir` to `/var/lib/meilisearch/snapshots`. These values for `dump_dir` and `snapshot_dir` are exactly equivalent to the upstream defaults; as long as the working directory is `/var/lib/meilisearch` (which it now is). `dump_dir` and `snapshot_dir` are mostly set for aesthetic consistency with `db_path`; their values don't actually matter and these defaults could be removed and the module would behave identically.

The default value for `db_path` is **wrong** and i have not bothered to fix it. All upstream documentation suggests that the database should be placed in a directory `data.ms` relative to the state directory. The upstream default value for `db_path` is `./data.ms/`. Our default *was* already wrong before i touched it, and fixing it is out of scope for this PR which aims to make no breaking changes. Meilisearch can work fine with this misconfiguration; but it is unfortunate that our `dumps` and `snapshots` directory is placed "inside" of the database.

---

Despite most of these changes being backwards-compatible or non-breaking in every way that matters, they *did* actually cause my system to break for the simple reason that i was running a really outdated Meilisearch. I set up Sharkey like 14 months ago and never bothered doing the database upgrades; so, i just pinned meilisearch to 1.8.3 and never looked back. That version does conditional compilation of the entire analytics feature, so the `no_analytics=true` set by default from this PR caused the service to fail initialization; this is an unknown config key. It went unnoticed before, since it would just ignore unknown environment variables. Other users *may* have similar issues once this is merged? But our module doesn't actively support such old versions of meilisearch; this is fine i reckon.

---

Finally, while i was finishing up this PR, i noticed `nixosTests.meilisearch` was failing. It also fails on the master branch; this isn't caused by my PR, but rather by a race condition that existed there since forever ago. I went ahead and fixed that. It's completely separate to everything else i'm doing; so i've ordered that commit first. The NixOS test *does* indeed now pass with my changes.

`nixosTests.sharkey` also passes (it makes use of meilisearch)

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424481
base-commit: d1be3afb6146fc3a6ae4f4ac6fc2c79e324b9aee
