From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: ignores uncomitted changes - different behavior from non-ng
Date: Thu, 10 Jul 2025 10:40:13 +0000
Message-ID: <424014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424014
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I used to be able to make changes and test them in a vm with `nixos-rebuild build-vm --flake './#mymachine'`

With `nixos-rebuild-ng` I have to do `nix build .#nixosConfigurations.mymachine.config.system.build.vm`, because `nixos-rebuild-ng` only seems to build the old, unchanged system (I'm talking about uncommitted changes to files known to git - and it's weird that they take effect with nix build and the non-ng version but not with `nixos-rebuild-ng build-vm ...`)

### Steps to reproduce

1. make some changes to a flaked nixos configuration known to git
2. run `nixos-rebuild-ng build-vm` for that configuration
3. observe that the uncomitted changes are ignored, when they were not for the non-ng version

### Expected behaviour

I expect it to be a full drop-in replacement with the old behavior - or if this is indended, it should be mentioned prominently, e.g. in the release-notes

### Notify maintainers

@thiagokokada 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424014
