From: "Redrield" <Redrield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atlauncher: Nix packaged version triggers cloudflare on atlauncher APIs
Date: Fri, 04 Apr 2025 20:42:35 +0000
Message-ID: <396123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396123
X-GitHub-Login: Redrield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Versions of ATLauncher from nixpkgs derivations on both stable and unstable fail to resolve loader versions due to requests to https://api.atlauncher.com/v2/graphql being blocked by cloudflare

### Steps to reproduce

Using atlauncher from either stable or unstable, with a valid account connected:
1. Go to Create Pack
2. Select any loader from the provided options
3. Loader Version dropdown changes to "Error Getting Versions", with notes about an HTTP 403 in the console

### Expected behaviour

Launcher should work in the same way as the packages supported by atlauncher

### Screenshots

![Image](https://github.com/user-attachments/assets/ac3a4167-65c1-4483-8037-ac40d9ed684d)

![Image](https://github.com/user-attachments/assets/0fd7cf4d-c1a7-4d54-a12e-f3152d9298e3)

### Relevant log output

```console

```

### Additional context

I've looked into this, and come to the following conclusions

1. ATLaunchers graphql endpoint, which is the request failing here, is behind a cloudflare proxy that the nixpkgs build seems to be triggering
2. By looking at the code of ATLauncher, the HTTP client used for API requests includes a SHA1 digest of the jarfile running in the User-Agent
3. The SHA1 digest of the nixpkgs-compiled jarfile is different from the digest of the jarfile distributed by ATLauncher. Packaging the precompiled jarfile rather than building from source resolves the issue.
4. The nixpkgs digest also differs from digests of files compiled outside of a derivation, using the same gradle tasks as the derivation (shadowJar)

Through all of those, I have a feeling that since clients reporting with the specific user agent observed from the nixpkgs-packaged client is so small relative to the total number of clients reporting in this way, a single (or small number) of bad actors using the nixpkgs package would be enough to trigger a cloudflare blacklist against any requests that contain a similar user agent. The best way to get around this issue would be to return to packaging the binary, which I've confirmed doesn't suffer from the same issue. 

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 24.11 (Vicuna), 24.11.20250401.02f2af8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kaitlyn/.config/nix/nix.conf:/nix/store/qmnv9qinf869qriy6ch474jcmiv1q548-kservice-5.116.0-bin/etc/xdg/nix/nix.conf:/nix/store/gj3f3hyiphs06knsc2d1z63ffs9g6rqh-at-spi2-core-2.54.1/etc/xdg/nix/nix.conf:/home/kaitlyn/.config/kdedefaults/nix/nix.conf:/nix/store/li9x98wqqifr3lc6hhi59yw7fb5wvqi6-plasma-workspace-5.27.11.1/etc/xdg/nix/nix.conf:/nix/store/sn9vhxc5dnxq2l90i6hdk17ifb4cfrnv-kdelibs4support-5.116.0/etc/xdg/nix/nix.conf:/nix/store/d1lsjw2hdypw51dp8zxvmbc9d3d5l0vs-baloo-5.116.0/etc/xdg/nix/nix.conf:/nix/store/qmnv9qinf869qriy6ch474jcmiv1q548-kservice-5.116.0-bin/etc/xdg/nix/nix.conf:/nix/store/pkmvhqq7h4akmg1hmmh18likimzg8a02-kio-5.116.0/etc/xdg/nix/nix.conf:/nix/store/val7jl1dhipm5h33sa0zgng8852q76a6-kxmlgui-5.116.0-bin/etc/xdg/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kaitlyn/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kaitlyn/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kaitlyn/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/r42v4ffs49wljz8lpq0za5hp7in9fw1d-lix-2.91.1/share`
 - nixpkgs: `/nix/store/yl6bc4g0axk5z4v0lsz8fzpxkc3yv1jl-source`
```

### Notify maintainers

@GetPsyched 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/396123
