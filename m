From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mastodon; Releasenotes and (possibly) better error messages for `streamingProcesses`
Date: Mon, 27 Nov 2023 23:52:40 +0000
Message-ID: <270522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270522
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

/cc @erictapen We briefly discussed this in chat.
Explicitly declaring `services.mastodon.streamingProcesses` is now necessary, but wasn't in the module shipped with 23.05. This PR contains 2 things:

- commit number one: That breaking change IMHO should be mentioned in the release notes, this adds the corresponding info.
- commit number two, this is a currently still broken proposal I'd like to get feedback on:
  IMHO the current error message when forgetting to declare the new necessary option is rather obscure and not immediately obvious, you at least need to resort to `--show-trace` to discover what's actually going on or explicitly look up that option.
  I manually modified `nixos/tests/web-apps/mastodon/standard.nix` by undeclaring the option in there, this is how the error looks like right now:
    ```
    $ nix-build . -A pkgs.mastodon.passthru.tests.mastodon.standard 
  error: The option `nodes.server.services.mastodon.streamingProcesses' is used but not defined.
  (use '--show-trace' to show detailed location information)
  ```
  My idea is to cover this case with assertions that can provide a better error message. Unfortunately, I currently still struggle with typing:
  ```
  $ nix-build . -A pkgs.mastodon.passthru.tests.mastodon.standard
  error: cannot compare null with an integer
  (use '--show-trace' to show detailed location information)
  ```
  Before investing more time into the assertions thing, I'd like to gather feedback whether we actually want something like that. Otherwise, I am totally fine with just merging the release notes commit.

## Things done

- Built and visually inspected manual on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/270522
base-commit: 4b03a58b87584367ea61d37382000494b40d4ace
