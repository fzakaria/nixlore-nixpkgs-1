From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] youtrack: 2026.2.19656 -> 2026.3.21046
Date: Fri, 11 Dec 2026 11:57:21 +0000
Message-ID: <600753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600753
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211115721.DB-3-n_YXxNM0V5PfZurl2GzX4xin4TrapDobVnll7s@z>

It was kind of a pain, but I think this is a mostly foolproof way of upgrading. I've made some options top-level again because they moved to different names in the configuration file and I don't think the user should need to deal with that.

As far as I understand, the RingMigrator introduced in 2026.3 migrates some options from other config files which were created by the UI wizard to our declarative jvmoptions. As far as I can tell, the three options it migrates are `listen-port`, `base-url` and `statistics-upload` which luckily defaults to `false`. I've made `baseUrl` required because it doesn't make much sense not to set it. `port` is most likely already specified in one's nixos configuration if it isn't the default, so people are unlikely to miss it when migrating.

Binding to a listen address is no longer supported, it now always binds to all network interfaces. The hacky symlinks in the package are no longer needed. The package and module migration only make sense together, you can't use the module with an older package or the package with an older module.

The update script was broken ever since the source is a docker image. I don't feel like building a replacement but it's probably a matter of looking at the latest tag on some docker hub and getting the version and imageDigest from that.

- [ ] nixos release note
- [ ] check package version in module?
- [x] escape/quote java values in jvmoptions file

I've used codex for testing the migration but all code and prose is mine.

LLM-generated migration test, for reference: https://gist.github.com/Lucus16/d17439309a2df74dd58c887a3d26bf60

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600753
base-commit: 46d31243a813d1a664d4108a0a13e8c6342541ea
