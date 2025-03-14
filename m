From: "bricked-dev" <bricked-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: turbo-unwrapped-2.4.2
Date: Fri, 14 Mar 2025 19:15:51 +0000
Message-ID: <389902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389902
X-GitHub-Login: bricked-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

I attempted to install `modrinth-app-0.9.0` in `environment.systemPackages`, but that relies on Turbo.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/292260128

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/v9hkn3r6pmsavp42nzjanj4bdgni7l6b-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/turbo-unwrapped-2.4.2-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release --package turbo
   Compiling proc-macro2 v1.0.85
   ...
   Compiling globwatch v0.1.0 (/build/source/crates/turborepo-globwatch)
error[E0282]: type annotations needed
   --> crates/turborepo-globwatch/src/lib.rs:217:50
    |
217 | ...                   .extract_if(|p| p.starts_with(flush_dir.as_path()))
    |                                    ^  - type must be known at this point
    |
help: consider giving this closure parameter an explicit type
    |
217 |                                     .extract_if(|p: /* Type */| p.starts_with(flush_dir.as_path()))
    |                                                   ++++++++++++

error[E0061]: this method takes 2 arguments but 1 argument was supplied
   --> crates/turborepo-globwatch/src/lib.rs:217:38
    |
217 | ...                   .extract_if(|p| p.starts_with(flush_dir.as_path()))
    |                        ^^^^^^^^^^---------------------------------------- argument #2 is missing
    |
note: method defined here
   --> /build/rustc-1.85.0-src/library/alloc/src/vec/mod.rs:3700:12
help: provide the argument
    |
217 |                                     .extract_if(|p| p.starts_with(flush_dir.as_path()), /* filter */)
    |                                                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

   Compiling turborepo-lockfiles v0.1.0 (/build/source/crates/turborepo-lockfiles)
Some errors have detailed explanations: E0061, E0282.
For more information about an error, try `rustc --explain E0061`.
error: could not compile `globwatch` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.16, NixOS, 25.05 (Warbler), 25.05.20250224.0196c01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/593xvgv994xlkm5mb7w4p1xxnzrs9wv6-source`

### Notify maintainers

@dlip @getchoo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/389902
