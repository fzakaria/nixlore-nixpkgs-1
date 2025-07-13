From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild(-ng): --upgrade doesn't respect --sudo/--use-remote-sudo
Date: Sun, 13 Jul 2025 06:19:40 +0000
Message-ID: <424749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424749
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I was helping my friend install NixOS. I always use `--sudo/--use-remote-sudo` flag. I recommended that he use this flag as well, but when he tried to upgrade the system using a single command:

```bash
nixos-rebuild boot --sudo --upgrade
```

it didn’t work. In `nixos-rebuild(-ng)`, the `nix-channel --update` is executed as the current user. However, I believe it should always be run as root, because the description of this option says:

> Update the root user's channel named ‘nixos’ before rebuilding the system.

But it doesn't if nixos-rebuild(-ng) was run not from root, and `--sudo/--use-remote-sudo` doesn't nothing in such case.

But this doesn’t happen if `nixos-rebuild(-ng)` is not run as root, and in this case, `--sudo/--use-remote-sudo` flag doesn’t help either.

### Steps to reproduce

install nixos, try to upgrade it using `nixos-rebuild boot --sudo --upgrade`

### Expected behaviour

`nix-channel --update` is always run as root

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm not sure if this was discussed before, but I couldn't find an issue that directly describes it — only the first comment in #381814 mentions it

### Notify maintainers

@thiagokokada @Mic92 @K900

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424749
