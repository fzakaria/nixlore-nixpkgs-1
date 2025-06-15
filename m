From: "wale" <wale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs: Performance regression with NuxtJS (Vue) projects
Date: Sun, 15 Jun 2025 09:39:06 +0000
Message-ID: <416915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416915
X-GitHub-Login: wale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using NixOS provided Node binaries (**regardless of Node version**), any Nuxt project will take up to 5+ minutes to launch with the development server (`npm run dev`). Not replicable using tooling such as [nix-nvm](https://github.com/jim3692/nix-nvm).

Relevant Nuxt issue: nuxt/nuxt#28023

### Steps to reproduce

1. Clone this repository - https://github.com/wale/nuxt-nix-repro and run `direnv allow` (if using `nix-direnv`)
   - Alternatively, you can use a fresh Nuxt project, and create a Nix flake with `nodejs` installed in the devshell.
2. Update Nix and `npm` packages: `nix flake update && pnpm upgrade -P`
3. Run the development server (`pnpm dev`)

### Expected behaviour

Nuxt development server starts in < 1 minute.

### Screenshots

Screenshots and log output provided in nuxt/nuxt#28023.

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250523.063f43f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/khwrmv3vkmc60ig18h90rf0iadis95na-source`

### Notify maintainers

@aduh95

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416915
