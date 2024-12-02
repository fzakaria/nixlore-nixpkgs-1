From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jellyfin IPv6 Incompatibility
Date: Mon, 02 Dec 2024 20:32:43 +0000
Message-ID: <361204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361204
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When IPv6 is enabled system-wide, Jellyfin fails to make http requests for metadata, and in-turn, populating any media.

## Steps To Reproduce

Steps to reproduce the behavior:

1. set `networking.enableIPv6` to true
2. Enable the Jellyfin module
3. Add media to Jellyfin
4. Observe the lack of the population of content in Jellyfin

## Expected behavior

From a nixpkgs perspective, a `throw` or warning should be thrown to alert the user of this issue. Took me a very long while to figure out the root cause.

## Additional context

https://github.com/jellyfin/jellyfin/issues/12255
https://github.com/lyarenei/jellyfin-plugin-listenbrainz/issues/107

## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05.20241201.ac35b10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source`
 ```

## Notify maintainers

@nyanloutre @minijackson @purcell @jojosch

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361204
