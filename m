From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs: unexpected behaviour / usage of hiprio
Date: Mon, 02 Jun 2025 07:24:23 +0000
Message-ID: <413155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413155
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

hiPrio usage was introduced by https://github.com/NixOS/nixpkgs/commit/6462eb6bdde8ebeaf7439455a52758ddc82be4f0 / @domenkozar - unfortunately without reasoning.

We suddenly ran into the situation, that nixpkgs.nodejs (nodejs v22) and nixpkgs.nodejs_20 were in the nested buildInputs, but the collision was not detected. We were wondering why nodejs will always win, until we have noticed the hiPrio usage. Users do not expect something to happen for all-packages.nix attributes, please reconsider the usage - it looks like a quick fix which is 8 years old.

### Steps to reproduce

```
  pkgs.buildEnv rec {
    name = "xxx";
    paths = [pkgs.nodejs_20 pkgs.nodejs];
  }
```

### Expected behaviour

collision error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

n/a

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413155
