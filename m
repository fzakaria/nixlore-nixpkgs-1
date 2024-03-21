From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `Libsystem`: `tar -xzf $downloadedFile` fails because file has been moved to `$renamed`
Date: Thu, 21 Mar 2024 17:02:04 +0000
Message-ID: <297765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297765
X-GitHub-Login: runeksvendsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The line https://github.com/NixOS/nixpkgs/blob/a255182f567abd87acc59206780627bccab0d10d/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix#L21 fails because the line https://github.com/NixOS/nixpkgs/blob/a5f6f1555f5ce57962b7573c6da58e025e18e514/pkgs/build-support/fetchzip/default.nix#L54 has moved the downloaded file to `"$renamed"`.

Error:

```
+++ tar -xzf /tmp/nix-shell.rFOy1R/file --strip-components=1
tar (child): /tmp/nix-shell.rFOy1R/file: Cannot open: No such file or directory
tar (child): Error is not recoverable: exiting now
tar: Child returned status 2
tar: Error is not recoverable: exiting now
```

### Steps To Reproduce

```bash
#!/usr/bin/env bash

set -euxo pipefail

PKGS="$1"

DRV=$(nix-instantiate --option substituters "" -A darwin.Libsystem "$PKGS")

for source in $(nix derivation show "$DRV^*" |jq -r ".\"$DRV\".inputDrvs | keys[]"|grep "source.drv$"); do
  if nix derivation show "$source^*"|jq ".\"$source\".env.urls"|grep darling; then
    nix-build --check "$source"
  fi
done
```

See https://github.com/runeksvendsen/debug-nixpkgs-issue-288746 for a CI run including both the above script for multiple nixpkgs versions as well as a bisect script that reveals [commit](https://github.com/NixOS/nixpkgs/commit/5a6a31e54ddaf59aa8e1c5e7e9b02623d4881c34) as the breaking commit. 

### Additional context

Running macOS Ventura 13.6.3 (22G436).

### Notify maintainers

@copumpkin @gridaphobe

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.20.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297765
