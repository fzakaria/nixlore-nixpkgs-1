From: "JustAnotherCodemonkey" <JustAnotherCodemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't set max cores for Blender build
Date: Fri, 24 May 2024 10:48:28 +0000
Message-ID: <314252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314252
X-GitHub-Login: JustAnotherCodemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Issue

I'd like to use Blender with CUDA/OptiX enabled but I'm having a major issue: I am not able to build myself via nixpkg overrides without getting OOM'd. I've tried multiple methods to control the number of build jobs but nothing has worked.

### Additional context

Things I've tried to control the number of build jobs (none of these had any effect):

- Setting the -j flag for nixos-rebuild
- Using NIX_BUILD_CORES (I think, if I remember right)
- Exporting the NPROCS variable into nixos-rebuild

It would seem the issue is that Blender uses its own build system wrapper that cuts out the ability for nix to control this. There probably needs to be a method of control inserted into the derivation so that an argument override can control this. I don't see any other way as it stands.

### Notify maintainers
@veprbl @cillianderoiste

### Metadata
```
[me@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.91, NixOS, 23.11 (Tapir), 23.11.7237.46397778ef1f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314252
