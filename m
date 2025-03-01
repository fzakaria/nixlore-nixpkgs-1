From: "mjmaurer" <mjmaurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aider-chat: Using withPlaywright does not fully install playwright
Date: Sat, 01 Mar 2025 01:06:15 +0000
Message-ID: <385961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385961
X-GitHub-Login: mjmaurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

As per the [Playwright NixOS page](https://nixos.wiki/wiki/Playwright), playwright requires that some browsers be installed and that any app use the `PLAYWRIGHT_BROWSERS_PATH` option to point to them. The aider-chat package does not do this, leaving it to the user. See [this PR](https://github.com/NixOS/nixpkgs/pull/354796) where users discuss this
 
`playwright-driver.browsers` is a large dependency, so maybe this makes more sense in a NixOS service or home-manager module. However, I'll add a PR with the setup to add it to the aider-chat package.

### Steps to reproduce

```
nix-shell -p python311Packages.aider-chat.withPlaywright
aider --message "/web https://github.com/NixOS/nixpkgs/raw/refs/heads/master/README.md"
```

This outputs:
```
Aider v0.74.1
Main model: claude-3-5-sonnet-20241022 with diff edit format, prompt cache, infinite output
Weak model: claude-3-5-haiku-20241022

Scraping https://github.com/NixOS/nixpkgs/raw/refs/heads/master/README.md...
For the best web scraping, install Playwright:

/nix/store/d3alkzaq4a0yy8alnn0yamz62aim50qy-python3-3.12.8/bin/python3.12 -m playwright install
--with-deps chromium

See https://aider.chat/docs/install/optional.html#enable-playwright for more info.

Install playwright? (Y)es/(N)o [Yes]:
```

### Expected behaviour

Aider should scrape the page using playwright

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/s1fbk6a410xn8vcaj54iqv22agyn0ria-source`

### Notify maintainers

@happysalada 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/385961
