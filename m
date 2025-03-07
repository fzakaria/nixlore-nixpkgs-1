From: "castrup" <castrup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode-extensions.ms-python.python
Date: Fri, 07 Mar 2025 09:01:15 +0000
Message-ID: <387828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387828
X-GitHub-Login: castrup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

NixOS configuration - unstable is an overlay:

```
vscodeExtensions = with pkgs.unstable.vscode-extensions; [
      ms-python.python
];
environment.systemPackages = with pkgs; [
      vscodeExtensions
 ];
```

And this is how I attempt to build:
```
sudo nix-channel --update unstable
sudo nixos-rebuild switch
```


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure (although it indicates it is a dependency error).

### Link to Hydra build job

https://hydra.nixos.org/build/291885109

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/834qx0divx65xs31m5y7hjzjahv1y6g1-ms-python-python.zip.drv':
         specified: sha256-bq6xcNTzGsnoAcwjn4yyCVN7n4kXOPULHu0V2Vgzu68=
            got:    sha256-f573A/7s8jVfH1f3ZYZSTftrfBs6iyMWewhorX4Z0Nc=
error: 1 dependencies of derivation '/nix/store/60x8kkwylx5bknbnyskb8fdl0dabpac4-vscode-extension-ms-python-python-2025.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/35qrw9wp52gxrqw5mraw31p8gkaz69gc-vscode-extensions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l95nasj51nl48add41f1jw6vcik0jaih-vscodium-with-extensions-1.97.2.25045.drv' failed to build
```

### Additional context

I think this may come from [e9d2cb8](https://github.com/NixOS/nixpkgs/commit/e9d2cb8925f2a1c44856c61038de9de151ae9ef9), updating to ms-python v 2025.2.0.

I can't quite sus out whether there may have been additional changes to the marketplace download - there is a newer tag for 2025.3.2025030601, and there have been a few commits to their github repo. But I don't fully understand how that might cause changes to the hash?

Finally, I don't know how to navigate Hydra; it says that a dependency of the build failed, but the output is less than helpful (basically just the curl progress output from fetching the extension), and I don't see a "chain of 'Cached failures'" to track down, sorry.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10-zen1, NixOS, 24.11 (Vicuna), 24.11.714876.5d7db4668d7a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@pompydev 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/387828
