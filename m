From: "StrongSand94191" <StrongSand94191@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Swapspace option not properly configured out of box?
Date: Fri, 27 Dec 2024 05:55:31 +0000
Message-ID: <368492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368492
X-GitHub-Login: StrongSand94191
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When I set `services.swapspace.enable` to `true` in my configuration.nix, the Swapspace daemon starts, but nothing happens. When I run `swapspace --inspect`, it returns:
```
Error: Could not get filesystem information for swap directory '/nix/store/sagyf11l27503hidpz6vy0iwgqwgis0n-swapspace-1.18.1/var/lib/swapspace': No such file or directory
The filesystem holding swapspace's swap directory isn't big enough to hold useful swapfiles.
Please try to expand this partition or relocate it to a larger one, if possible; or if all else fails, choose a different swap directory in your swapspace configuration.
```
Basically, no matter what path you set in the config, Swapspace will always try to create its swap file at /\<nix store path\>/\<configured path\>.

## Steps to reproduce

Steps to reproduce the behavior:

1. Add `services.swapspace.enable = true;` to your `configuration.nix`.
2. Rebuild.
3. Run `swapspace --inspect` and see error.

## Expected behavior

The default path that Swapspace creates its swap file at should be `/usr/local/var/lib/swapspace`, and setting `swappath` in the Swapspace module settings should apply properly.

## Additional context

[I asked for help with this on Discourse](https://discourse.nixos.org/t/swapspace-option-not-properly-configured-out-of-box/57913) and was told to make a bug report.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@Luflosi
@phanirithvij
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368492
