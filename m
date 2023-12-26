From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: allow for user-provided (`.overrideAttrs`) out-of-tree patches to be passed to chromium-unwrapped
Date: Tue, 26 Dec 2023 09:10:47 +0000
Message-ID: <276884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276884
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👋🏻 happy holiday season everyone! 🎄 

### Describe the bug
It is currently impossible to apply any custom patches to chromium source code due to how its derivation structured - it is a wrapper around another "unwrapped" derivation that can't be influenced directly.

### Steps To Reproduce
Steps to reproduce the behavior:

Trying the usual overlay approach of
```nix
(self: super: {
  chromium = super.chromium.overrideAttrs(old: {
    patches = (old.patches or []) ++ [ "my-patch-1.patch" "my-patch-2.patch" ];
  };
})
```
results in patches being applied to the wrapper `chromium` derivation, which doesn't have a source and doesn't even run the `patchPhase` anyway. Getting to the unwrapped derivation is at the moment impossible.

### Expected behavior
Being able to add more patches, either through the standard `patches` key or a custom one (like `userPatches` or something?).

### Additional context
This holiday season I finally decided to pull the plug and switch from Gentoo to NixOS. Unfortunately I ran into the inability to apply the set of Chromium patches that I maintain. I am happy to contribute whatever fixes needed to make this supported, but would need some guidance as to the best way of approaching this.

### Notify maintainers
ping @primeos @thefloweringash @networkException @emilylange 👋🏻 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[garry@heliodor:~]$ nix-shell -p nix-info --run "nix-info -m"this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux
copying path '/nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux' from 'https://cache.nixos.org/'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.20231220.d65bcea`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/276884
