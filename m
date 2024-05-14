From: "tomaskallup" <tomaskallup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodePackages.typescript-language-server
Date: Tue, 14 May 2024 11:52:48 +0000
Message-ID: <311638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311638
X-GitHub-Login: tomaskallup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build '<unstable>' -A 'nodePackages.typescript-language-server' --verbose`

### Build log
#### Output from build command
```console
unpacking source archive /nix/store/3b3nhgrrhjiwsdmlvqcmj7b4adbxdww9-typescript-language-server-4.3.3.tgz
chmod: changing permissions of './package/CHANGELOG.md': Invalid argument
chmod: changing permissions of './package/README.md': Invalid argument
chmod: changing permissions of './package/test-data': Invalid argument
chmod: changing permissions of './package/test-data/yarn-pnp': Invalid argument
chmod: changing permissions of './package/test-data/yarn-pnp/.yarn': Invalid argument
chmod: changing permissions of './package/test-data/yarn-pnp/.yarn/sdks': Invalid argument
chmod: changing permissions of './package/lib': Invalid argument
chmod: changing permissions of './package/lib/cli.mjs.map': Invalid argument
chmod: changing permissions of './package/lib/cli.mjs': Invalid argument
chmod: changing permissions of './package/LICENSE': Invalid argument
chmod: changing permissions of './package/package.json': Invalid argument
error: builder for '/nix/store/jp2ws3baw7xhvgsv5h5p3xbigl7nj3vp-typescript-language-server-4.3.3.drv' failed with exit code 1;
```
#### Log
```console
[user@system:~]$ nix log '/nix/store/jp2ws3baw7xhvgsv5h5p3xbigl7nj3vp-typescript-language-server-4.3.3.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
unpacking source archive /nix/store/3b3nhgrrhjiwsdmlvqcmj7b4adbxdww9-typescript-language-server-4.3.3.tgz
chmod: changing permissions of './package/CHANGELOG.md': Invalid argument
chmod: changing permissions of './package/README.md': Invalid argument
chmod: changing permissions of './package/test-data': Invalid argument
chmod: changing permissions of './package/test-data/yarn-pnp': Invalid argument
chmod: changing permissions of './package/test-data/yarn-pnp/.yarn': Invalid argument
chmod: changing permissions of './package/test-data/yarn-pnp/.yarn/sdks': Invalid argument
chmod: changing permissions of './package/lib': Invalid argument
chmod: changing permissions of './package/lib/cli.mjs.map': Invalid argument
chmod: changing permissions of './package/lib/cli.mjs': Invalid argument
chmod: changing permissions of './package/LICENSE': Invalid argument
chmod: changing permissions of './package/package.json': Invalid argument
```
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.11-lqx2, NixOS, 23.11 (Tapir), 23.11.4516.e0da498ad77a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, unstable"`
 - channels(armeeh): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311638
