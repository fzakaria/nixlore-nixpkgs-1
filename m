From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: morgen
Date: Thu, 26 Oct 2023 21:45:52 +0000
Message-ID: <263654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263654
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build morgen (`nix build github:NixOS/nixpkgs/master#morgen`)

### Build log

```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'morgen-3.0.1'
         whose name attribute is located at /nix/store/6004djxs86ij7fk73dc57k0cihm51qrq-source/pkgs/stdenv/generic/make-derivation.nix:311:7

       … while evaluating attribute 'installPhase' of derivation 'morgen-3.0.1'

         at /nix/store/6004djxs86ij7fk73dc57k0cihm51qrq-source/pkgs/applications/office/morgen/default.nix:26:3:

           25|
           26|   installPhase = ''
             |   ^
           27|     runHook preInstall

       error: Package ‘electron-22.3.27’ in /nix/store/6004djxs86ij7fk73dc57k0cihm51qrq-source/pkgs/development/tools/electron/binary/generic.nix:35 is marked as insecure, refusing to evaluate.


       Known issues:
        - Electron version 22.3.27 is EOL
```

### Additional context
`morgen` fails to build because its dependency on Electron is locked to `electron-22`, which has reached its end of life and is, therefore, marked as insecure. Updating the Electron version should resolve this issue. I'm unsure about which Electron version to update to, which is why I haven't addressed the problem with a pull request myself.

### Notify maintainers
@WolfangAukang

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263654
