From: "maxheld83" <maxheld83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quartoMinimal: missing `which` runtime dependency
Date: Wed, 26 Mar 2025 00:01:57 +0000
Message-ID: <393246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393246
X-GitHub-Login: maxheld83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

`quarto render` some website fails with missing `which`.

### Steps to reproduce

Currently lacking a VM or local linux box, I can only reproduce this on GitHub Actions:

- [the failing build](https://github.com/dataheld/nullkomma/actions/runs/14071717059/job/39407200905)
- [the failing source (derivation)](https://github.com/dataheld/nullkomma/blob/ef35aeb24d4a7f712dc6f2831e0a28fd7fcaa592/flake.nix#L64-L81)

I was able to solve the issue by adding `which` to the `buildInputs`.

I would imagine, but cannot prove, that this will also reproduce the issue:

```sh
nix-shell -p quartoMinimal
quarto create project website mysite
cd mysite
quarto render
```

### Expected behaviour

I expected `quarto render` to pass.

### Screenshots

_No response_

### Relevant log output

```console
nullkomma-docs> Running phase: buildPhase
nullkomma-docs> quarto render
nullkomma-docs> ERROR: Error executing 'which': Failed to spawn 'which': entity not found: entity not found: entity not found
nullkomma-docs> 
nullkomma-docs> Stack trace:
nullkomma-docs>     at execProcess (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:4803:15)
nullkomma-docs>     at which (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:4917:27)
nullkomma-docs>     at rBinaryPath (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:26743:24)
nullkomma-docs>     at quartoEnvironmentParams (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:50918:30)
nullkomma-docs>     at filterParamsJson (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:50911:37)
nullkomma-docs>     at eventLoopTick (ext:core/01_core.js:175:7)
nullkomma-docs>     at async runPandoc (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:76833:24)
nullkomma-docs>     at async renderPandoc (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:78003:26)
nullkomma-docs>     at async Object.onRender (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:85546:36)
nullkomma-docs>     at async renderFileInternal (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:85523:17)
nullkomma-docs> make: *** [make/quarto.mk:4: render] Error 1
error: builder for '/nix/store/lzdq36djl25bkskds9nkj639m46xjqha-nullkomma-docs.drv' failed with exit code 2;
       last 22 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/szril4vd6iqpshr2ihswgl2q9zsbwnrh-zq3m31m0x5chc1zsc4cfp8hgdcpjknjp-source
       > source root is zq3m31m0x5chc1zsc4cfp8hgdcpjknjp-source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > quarto render
       > ERROR: Error executing 'which': Failed to spawn 'which': entity not found: entity not found: entity not found
       >
       > Stack trace:
       >     at execProcess (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:4803:15)
       >     at which (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:4917:27)
       >     at rBinaryPath (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:26743:24)
       >     at quartoEnvironmentParams (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:50918:30)
       >     at filterParamsJson (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:50911:37)
       >     at eventLoopTick (ext:core/01_core.js:175:7)
       >     at async runPandoc (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:76833:24)
       >     at async renderPandoc (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:78003:26)
       >     at async Object.onRender (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:85546:36)
       >     at async renderFileInternal (file:///nix/store/z24gpbiz0j8a7ch5qs8vszn8ws46mavq-quarto-1.6.33/bin/quarto.js:85523:17)
       > make: *** [make/quarto.mk:4: render] Error 1
       For full logs, run:
         nix log /nix/store/lzdq36djl25bkskds9nkj639m46xjqha-nullkomma-docs.drv
Error: 
   0: failed to build derivation
```

### Additional context

This would appear to be the place where quarto calls `which`:

https://github.com/quarto-dev/quarto-cli/blob/2546027c921215fb2d20afb018de2487c1a50a0a/src/core/path.ts#L108-L121

Perhaps this escapes the otherwise great nix mechanism to detect runtime dependencies from hashes?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-1021-azure, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.2`
 - nixpkgs: `/nix/store/p08jvcw823dpbc6rf5d65axaf4akzj4f-source`

### Notify maintainers

@minijackson
@MrTarantoga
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
GitHub: https://github.com/NixOS/nixpkgs/issues/393246
