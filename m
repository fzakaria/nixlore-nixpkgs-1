From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: nixpkgs-review broken by evaluation dependencies
Date: Fri, 22 Dec 2023 01:53:48 +0000
Message-ID: <275939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275939
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Part of https://github.com/NixOS/nixpkgs/issues/271217, related to https://github.com/NixOS/nixpkgs/pull/256324 

### Steps to reproduce

In the wild:

```
❯ nixpkgs-review pr --extra-nixpkgs-config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaEnableForwardCompat = false; }' 275921
...

         at /home/ss/.cache/nixpkgs-review/pr-275921-1/nixpkgs/pkgs/development/cuda-modules/flags.nix:222:27:

          221|           requestedJetsonDevices =
          222|             lists.filter (cap: cudaComputeCapabilityToIsJetson.${cap})
             |                           ^
          223|               cudaCapabilities;

       error: attribute '"8.6"' missing

       at /home/ss/.cache/nixpkgs-review/pr-275921-1/nixpkgs/pkgs/development/cuda-modules/flags.nix:222:32:

          221|           requestedJetsonDevices =
          222|             lists.filter (cap: cudaComputeCapabilityToIsJetson.${cap})
             |                                ^
          223|               cudaCapabilities;
       Did you mean one of 3.0, 3.2, 3.5, 3.7 or 5.0?
https://github.com/NixOS/nixpkgs/pull/275921 failed to build: Failed to list packages: nix-env failed with exit code 1
```

Minimal repro:

```
❯ nix build -f ./. --arg config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaEnableForwardCompat = false; allowUnfree = true; allowBroken = true; }' -L caffe
```

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275939
