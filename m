From: "mplanchard" <mplanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pnpn.fetchDeps: fetchDeps not rebuilding when packages updated for workspace package
Date: Wed, 09 Apr 2025 16:51:34 +0000
Message-ID: <397412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397412
X-GitHub-Login: mplanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

We're running into an issue with `pnpm.fetchDeps` where updates to the lockfile don't seem to cause rebuilds or for the hash to be recalculated, leading to an error installing packages rather than emitting a hash error. We have to interpret the install error as a probable hash error, then set the hash back to the empty string and run again to get the new hash.

### Steps to reproduce

If we build a package from a workspace like:

```nix
let pnpm = pnpm_10;
in
stdenv.mkDerivation {
  pname = "package";
  version = "0.0.1";
  src = lib.fileset.toSource {
    root = ../..;
    fileset = lib.fileset.unions [
      ../../pnpm-lock.yaml
      ../../pnpm-workspace.yaml
      ../../package.json
      ./.;
    ];
  };
  pnpmDeps = (pnpm.fetchDeps {
    inherit pname version src;
    pnpmWorkspaces = [
      "server"
      "client"
    ];
    hash = "sha256-X7+y99CwoF9xU0sOCL7rjiWjQvxApfha4k/7a/xRltQ=";
  });
  nativeBuildInputs = [
    pnpm
    pnpm.configHook
  ];
  buildPhase = ''
    runHook preBuild
    pnpm server build
    runHook postBuild
  '';
}
```

and then add/remove a package in its `package.json`, even though the lockfile is updated, it doesn't seem like `fetchDeps` is rebuilt, and we don't get a new hash. Instead, we get an error like:

```
       last 21 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/mrzicdzv73hi6d4xdlipn1qym1nr3wss-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Executing pnpmConfigHook
       > Configuring pnpm store
       > /build /build/source
       > /build/source
       > Installing dependencies
       > Scope: all 5 workspace projects
       > Lockfile is up to date, resolution step is skipped
       > Progress: resolved 1, reused 0, downloaded 0, added 0
       > Packages: +1186
       >
       > Progress: resolved 1, reused 0, downloaded 0, added 0
       > Progress: resolved 1186, reused 0, downloaded 0, added 0
       >  ERR_PNPM_NO_OFFLINE_TARBALL  A package is missing from the store but cannot download it in offline mode. The missing package may be downloaded from https://registry.npmjs.org/ajv/-/ajv-8.17.1.tgz.       > Progress: resolved 1186, reused 0, downloaded 0, added 0
```

### Expected behaviour

`fetchDeps` recognizes the updates and outputs the new hash

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.75, NixOS, 24.11 (Vicuna), 24.11.20250207.b30cff4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/715j80z96qwxhm97ylgfs51l2rxvj6fs-source`
```

### Notify maintainers


@Scrumplex @gepbird 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/397412
