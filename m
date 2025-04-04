From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dub-to-nix: Git dependencies do not build correctly when derivation is different
Date: Fri, 04 Apr 2025 05:15:51 +0000
Message-ID: <395933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395933
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Build fails when fetching Git dependencies because the URL has the `git+` prefix, which Git does not accept as a remote URL.

### Steps to reproduce

1. Clone https://github.com/Dadoum/Provision.git
2. Run dub-to-nix: `nix run nixpkgs#dub-to-nix`
3. Use the lock in a package (example: https://codeberg.org/sapphiree/flake/src/commit/c33122f26e1c402e7bc42db176057df27b44cb46/pkgs/anisette-server/default.nix)
4. Try to manually build the output derivation (you can get the path with e.g. `nix derivation show .#anisette-server`) `nix-build /nix/store/r0i0ya2wrdgn24iirdz4h0g6x1pfc7vf-Provision-fe879b1.drv`
5. Build fails

### Expected behaviour

The repo prefix should be stripped for the lock.json.

### Screenshots

_No response_

### Relevant log output

```console
this derivation will be built:
  /nix/store/r0i0ya2wrdgn24iirdz4h0g6x1pfc7vf-Provision-fe879b1.drv
building '/nix/store/r0i0ya2wrdgn24iirdz4h0g6x1pfc7vf-Provision-fe879b1.drv'...
exporting git+https://github.com/Dadoum/Provision.git (rev fe879b1148767767481b9c2753d4fd741cb2d7fa) into /nix/store/ivs617zcw7hw0sibh4gcpq28fzv4d7ps-Provision-fe879b1
Initialized empty Git repository in /nix/store/ivs617zcw7hw0sibh4gcpq28fzv4d7ps-Provision-fe879b1/.git/
git: 'remote-git+https' is not a git command. See 'git --help'.
fatal: remote helper 'git+https' aborted session
git: 'remote-git+https' is not a git command. See 'git --help'.
fatal: remote helper 'git+https' aborted session
git: 'remote-git+https' is not a git command. See 'git --help'.
fatal: remote helper 'git+https' aborted session
Unable to checkout fe879b1148767767481b9c2753d4fd741cb2d7fa from git+https://github.com/Dadoum/Provision.git.
error: builder for '/nix/store/r0i0ya2wrdgn24iirdz4h0g6x1pfc7vf-Provision-fe879b1.drv' failed with exit code 1;
       last 9 log lines:
       > exporting git+https://github.com/Dadoum/Provision.git (rev fe879b1148767767481b9c2753d4fd741cb2d7fa) into /nix/store/ivs617zcw7hw0sibh4gcpq28fzv4d7ps-Provision-fe879b1
       > Initialized empty Git repository in /nix/store/ivs617zcw7hw0sibh4gcpq28fzv4d7ps-Provision-fe879b1/.git/
       > git: 'remote-git+https' is not a git command. See 'git --help'.
       > fatal: remote helper 'git+https' aborted session
       > git: 'remote-git+https' is not a git command. See 'git --help'.
       > fatal: remote helper 'git+https' aborted session
       > git: 'remote-git+https' is not a git command. See 'git --help'.
       > fatal: remote helper 'git+https' aborted session
       > Unable to checkout fe879b1148767767481b9c2753d4fd741cb2d7fa from git+https://github.com/Dadoum/Provision.git.
       For full logs, run 'nix log /nix/store/r0i0ya2wrdgn24iirdz4h0g6x1pfc7vf-Provision-fe879b1.drv'.
```

### Additional context

This is just my assumption and I may be wrong, but when the derivation is different, it may try to fetch Git dependencies again, which triggers the error. The build succeeds when I run `nix-prefetch-git` on the failing dependency. Manually removing the prefix results in a hash mismatch.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05.20250402.2c8d3f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source`

### Notify maintainers

@TomaSajt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/395933
