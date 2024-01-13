From: "serpent213" <serpent213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.node-red.withNpmAndGcc does not work as expected, project support
Date: Sat, 13 Jan 2024 16:51:18 +0000
Message-ID: <280767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280767
X-GitHub-Login: serpent213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Even with `withNpmAndGcc` I was not able to install `node-red-contrib-modbus` via the palette manager. Result was:

```
13 Jan 04:53:24 - [info] Modul wird installiert: node-red-contrib-modbus, Version: 5.27.2
13 Jan 04:53:35 - [warn] Installation des Moduls node-red-contrib-modbus ist fehlgeschlagen:
13 Jan 04:53:35 - [warn] ------------------------------------------
13 Jan 04:53:35 - [warn] npm WARN config production Use `--omit=dev` instead.
npm WARN deprecated vm2@3.9.19: The library contains critical security issues and should not be used for production! The maintenance of the project has been discontinued. Consider migrating your code to isolated-vm.
npm ERR! code ENOENT
npm ERR! syscall spawn sh
npm ERR! path /persist/node-red/node_modules/serialport/node_modules/@serialport/bindings-cpp
npm ERR! errno -2
npm ERR! enoent spawn sh ENOENT
npm ERR! enoent This is related to npm not being able to find a file.
npm ERR! enoent
npm ERR! A complete log of this run can be found in: /persist/node-red/.npm/_logs/2024-01-13T03_53_25_156Z-debug-0.log
13 Jan 04:53:35 - [warn] ------------------------------------------
Error: Installation fehlgeschlagen
    at /nix/store/3bn3fgd1yqwf4rnpff6f0b954vlfxrra-node-red-3.1.0/lib/node_modules/node-red/node_modules/@node-red/registry/lib/installer.js:285:25
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
13 Jan 04:53:35 - [error] Error: Installation fehlgeschlagen
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup node-red service with `withNpmAndGcc` enabled
2. Open web interface, palette manager, install `node-red-contrib-modbus`

Running nixpkgs-23.11, tried with nodejs_18 and nodejs_20.

### Expected behavior
Clean install of the module. The palette manager works fine as is for `node-red-dashboard`, for example.

### Additional context
I was able to solve it with an override:

```nix
    (final: prev:
    {
      node-red = prev.nodePackages.node-red.overrideAttrs (oldAttrs: {
        nativeBuildInputs = oldAttrs.nativeBuildInputs or [] ++ [ prev.makeWrapper ];
        postInstall = oldAttrs.postInstall or "" + ''
          mkdir -p $out/bin
          wrapProgram $out/bin/node-red \
            --prefix PATH : "${prev.lib.makeBinPath [
              # module installation
              final.nodejs
              final.nodePackages.npm
              final.bash
              final.gcc
              # projects
              final.git
              final.openssl
              final.openssh ]}"
        '';
      });
    })
```

I would rename `withNpmAndGcc` to `withBuildEnv` (and have it include nodejs and bash) and add an additional option `withProjects` to provide deps for the new NodeRED project manager – but my Nix fu is reaching its limits here, to implement this cleanly.

### Notify maintainers

@pbsds @emilylange @chewblacka @h7x4 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 23.11 (Tapir), 23.11.20240108.6723fa4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280767
