From: "Twiggeh" <Twiggeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: playwright-driver: Can't find webkit
Date: Sun, 13 Apr 2025 10:42:30 +0000
Message-ID: <398324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398324
X-GitHub-Login: Twiggeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When running playwright, it cannot find webkit, as it is searching in `"playwright-browsers/webkit_ubuntu..."`, whereas the actual dependency is installed in just `"playwright-browsers/webkit-number"`.

It doesn't seem to be a version mismatch as the version specified in nix is `1.50.1`& in `node_modules/@playwright/test` it's the same. 

### Steps to reproduce

Version of `@playwright/test` is `1.50.1`

```nix
{
  description = "Client Test";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system: 
      let 
        pkgs = nixpkgs.legacyPackages.${system};
        buildPkgs = with pkgs; [ nodejs ];
        buildInputPkgs = with pkgs; [ playwright-driver.browsers ];
      in
        {
          devShell = pkgs.mkShell {
            buildInputs = buildPkgs;
            nativeBuildInputs = buildInputPkgs;
            shellHook = ''
                export PLAYWRIGHT_BROWSERS_PATH=${pkgs.playwright-driver.browsers}
                export PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS=true
              '';
          };
        }
    );
}
```

### Expected behaviour

It should probably use the supplied webkit ? I am unsure as how non-apple devices would be handled.

### Screenshots

_No response_

### Relevant log output

```console
Error: browserType.launch: Executable doesn't exist at /nix/store/z0r4ysn6a6igv2qv8hy1mhbj48lc2fby-playwright-browsers/webkit_ubuntu20.04_x64_special-2092/pw_run.sh

## ls 
z0r4ysn6a6igv2qv8hy1mhbj48lc2fby-playwright-browsers/
chromium-1155  chromium_headless_shell-1155  ffmpeg-1011  firefox-1471  webkit-2123
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19-1-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers

@kalekseev 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/398324
