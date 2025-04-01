From: "jude" <jude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonRelaxDepsHook interferes with one-line postBuild
Date: Tue, 01 Apr 2025 21:03:06 +0000
Message-ID: <395297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395297
X-GitHub-Login: jude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

While debugging some pkgs.python3Packages.buildPythonPackage code I defined a postBuild hook with an echo command that ended up clobbering the pythonRelaxDeps settings, which was surprising.

The issue was that my postBuild script didn't end in a semicolon, so when pythonRelaxDepsHook was added to postbuild at https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh#L112, it ended up as an extra argument to the echo command, so pythonRelaxDepsHook was never called.

I think the issue could be avoided that line in python-relax-deps-hook.sh was changed to ```postBuild+=$'\npythonRelaxDepsHook'``` which should force pythonRelaxDepsHook to evaluated on it's own line.

Another approach would be to use something like ```postBuild+="; pythonRelaxDepsHook"```, but that needs some extra logic to check if postBuild script already ends in a semicolon, since bash throws an error when it see 2 consecutive semicolons, instead of treating it as a noop:
```
$ eval "echo 1;;echo 2"
bash: syntax error near unexpected token `;;'
```
If anyone else runs into this, try adding a semicolon to the end of your postBuild script.

### Steps to reproduce

Here's a flake.nix file with the problem:
```
{
  description = "Setting postBuild clobbers pythonRelaxDeps";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      p3p = pkgs.python3Packages;

      atproto = pkgs.python3Packages.buildPythonPackage rec {
        pname = "atproto";
        version = "0.0.59";
        format = "pyproject";
        doCheck = false;

        src = pkgs.fetchPypi {
          inherit pname version;
          hash = "sha256-JqteqPcYxFaMVwBLT8sy0zF+B9lfTfIQe1OcMooZEIg=";
        };

        buildInputs = [
           p3p.poetry-core
           p3p.poetry-dynamic-versioning
        ];

        dependencies = [
            p3p.click
            p3p.cryptography
            p3p.dnspython
            p3p.httpx
            p3p.libipld
            p3p.pydantic
            p3p.typing-extensions
            p3p.websockets
        ];

        POETRY_DYNAMIC_VERSIONING_BYPASS = version;

        pythonRelaxDeps = [
             "websockets"
        ];
        postBuild = ''echo "reached postBuild"'';   # this clobbers pythonRelaxDeps ?!? 

      };
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = [ atproto  ];
      };
    };

}

```
Running 'nix develop' with this leads to
```
error: builder for '/nix/store/j2f6krk094nxhcbf6dxv22inyh0sjf8r-python3.12-atproto-0.0.59.drv' failed with exit code 1;
       last 25 log lines:
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/0a8qfa6s2m2ldyqk2vzhyq6vb7yf040i-atproto-0.0.59.tar.gz
       > source root is atproto-0.0.59
       > setting SOURCE_DATE_EPOCH to timestamp 1740318812 of file "atproto-0.0.59/pyproject.toml"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 0.0.59
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built atproto-0.0.59-py3-none-any.whl
       > Finished creating a wheel...
       > reached postBuild pythonRelaxDepsHook
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for atproto-0.0.59-py3-none-any.whl
       >   - websockets<14,>=12 not satisfied by version 15.0.1
       For full logs, run 'nix log /nix/store/j2f6krk094nxhcbf6dxv22inyh0sjf8r-python3.12-atproto-0.0.59.drv'.
error: 1 dependencies of derivation '/nix/store/1022v83ljqwia9pvpbi7sqssdg123niy-nix-shell-env.drv' failed to build
```
Note the " reached postBuild pythonRelaxDepsHook" line in the output.

When I add a semicolon to the postBuild line ala ```postBuild = ''echo "reached postBuild";'';```, the command succeeds

### Expected behaviour

The pythonRelaxDeps dependencies should have been relaxed even when postBuild didn't end in a semicolon.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-76060903-generic, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```
### Notify maintainers

@mweinelt  @natsukium  based on https://github.com/NixOS/nixpkgs/blob/nixos-unstable/maintainers/team-list.nix#L970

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
GitHub: https://github.com/NixOS/nixpkgs/issues/395297
