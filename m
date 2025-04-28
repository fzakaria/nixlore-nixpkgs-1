From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mealie
Date: Mon, 28 Apr 2025 10:38:39 +0000
Message-ID: <402498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402498
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Since the `nodejs_18` drop in #399426, `mealie`'s frontend has been marked as `broken=true` since it can't build with Node.js 20 (see upstream bug report mealie-recipes/mealie#5400).

### Can Hydra reproduce this build failure?

No, Hydra can reproduce this build failure (because it doesn't try to build `broken=true` packages).

### Relevant log output

```console
error: builder for '/nix/store/ygp9r00j6jxgzc5qcn171cncz4vl7xrj-mealie-frontend.drv' failed with exit code 1;
       last 15 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/z2l08lgjl378026ya9paf13g7pqxc2gy-source/frontend
       > source root is frontend
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > yarn config v1.22.22
       > success Set "yarn-offline-mirror" to "/nix/store/ghg2gwmwhspgzc3j8l6m925a3fm7wprb-offline".
       > Done in 0.03s.
       > yarn install v1.22.22
       > [1/4] Resolving packages...
       > [2/4] Fetching packages...
       > error @nuxt/types@2.16.3: The engine "node" is incompatible with this module. Expected version "^14.18.0 || ^16.10.0 || ^17.0.0 || ^18.0.0 || ^19.0.0". Got "20.19.0"
       > error Found incompatible module.
       > info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
       For full logs, run 'nix log /nix/store/ygp9r00j6jxgzc5qcn171cncz4vl7xrj-mealie-frontend.drv'.
error: 1 dependencies of derivation '/nix/store/4jrdaaifnmh784zg0b0av54k5zi36mjk-mealie-2.8.0.drv' failed to build
```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@litchipi @anoadragon453 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402498
