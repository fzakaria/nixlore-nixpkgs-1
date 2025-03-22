From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: authelia: session retrieval failure
Date: Sat, 22 Mar 2025 23:58:15 +0000
Message-ID: <392231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392231
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Unstable (25.05)

### Describe the bug

Authelia recently encountered a bug in handling of sessions that led to clearing of sessions within a short timeframe; see also: https://github.com/authelia/authelia/issues/8980

While the nixpkgs version meets or exceeds the required version `4.39.1`, it does not apply all required options to correct the regression. The changeset to resolve this issue is described in this pr: https://github.com/authelia/authelia/pull/9004 - this includes an addition to the go build environment variables that are not handled for in the nixpkgs build process leading to the original problem still persisting.

### Steps to reproduce

Setup an authelia instance as per `services.authelia.instances.<name>.*`

Authenticate to a downstream service, in my experience I did not even need to attempt to auth multiple times, instead API calls caused the upstream issue of a session termination.

### Expected behaviour

Authelia is does not terminate sessions as per https://github.com/authelia/authelia/issues/8980

### Screenshots

_No response_

### Relevant log output

NA - even in debug mode, authelia does not note the upstream issue in my experience

### Additional context

I have tested a local fix via;

Addition of the following to `sources.nix`
```nix
env.GOEXPERIMENT = "nosynchashtriemap";
```
Modification of `default.nix` to include the above `env` content and utilise it within `buildGoModule` as en example:
```nix
...
let
  inherit (import ./sources.nix { inherit fetchFromGitHub; })
    env
    pname
    version
    src
    vendorHash
    ;

  web = authelia-web;
in
buildGoModule rec {
  inherit
    env
    pname
    version
    src
    vendorHash
    ;
...
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250321.94c4dbe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/dbg8dsy231ckdqdz6hjwzmp9cfa6bfqf-source

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/392231
