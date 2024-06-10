From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rustc on staging
Date: Mon, 10 Jun 2024 02:43:04 +0000
Message-ID: <318674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318674
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build 'github:NixOS/nixpkgs?ref=afa876d6feea138d23310cc19662b0d3364570d9#rustc'` (tested only on Darwin).

### Build log

https://gist.github.com/reckenrode/53c181f0c8fff37707e719734250024c

### Additional context

Possibly due to https://github.com/NixOS/nixpkgs/pull/316761. https://github.com/NixOS/nixpkgs/pull/317273 may be related to the fix, but it targets machine flags not hardening flags.

Clang does [provide][1] `hardeningUnsupportedFlagsByTargetPlatform`, but if Rust is not invoking a wasm32-unknown-unknown target clang, I don’t think that will apply.

### Notify maintainers

@risicle @alyssais

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

I actually have the Darwin sandbox disabled, so I don’t know what’s up with `nix-info`.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

[1]: https://github.com/NixOS/nixpkgs/blob/cd7ec2419a9a98e9119d64f5b0cbaa069e53c298/pkgs/development/compilers/llvm/common/clang/default.nix#L141-L143

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318674
