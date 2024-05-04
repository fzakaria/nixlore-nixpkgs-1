From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Sat, 04 May 2024 11:51:33 +0000
Message-ID: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split-off from #279894 to avoid a breaking change late in 24.05's release cycle.

~~**Do not merge before `staging` [stops being included](https://github.com/NixOS/nixpkgs/issues/303285) in the release (not before 2024-05-15 AoE)**~~


## Description of changes

- [x] Default `services.openssh.authorizedKeysInHomedir` to `false` **on `stateVersion` 24.11 and later**
  By request of maintainer, and would prevent future issues similar to #31611
- [x] Make the default depend on `stateVersion`, blocked on #325610
  see [eval failure](https://gist.github.com/GrahamcOfBorg/ddcd43987a6ce4cddfcdfbf24522ec39) on @ofborg
- [x] Document the ~~breaking~~ change in a release note.
  ~~The 24.11 release notes file doesn't exist yet.~~


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) `openssh`
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/staging/nixos/doc/manual/release-notes/rl-2411.section.md)
  - [x] (Module updates) Added a release notes entry if the change is significant
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/309025
base-commit: 37e51b08d4e65f3c775d0fbfc4dda12efd0f4ab7
