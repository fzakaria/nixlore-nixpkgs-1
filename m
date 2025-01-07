From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Headscale base_domain assertion is more strict than package's configuration check
Date: Tue, 07 Jan 2025 14:35:17 +0000
Message-ID: <371821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371821
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Now that #358255 has been merged, Headscale's overly strict base_domain assertion (see https://github.com/juanfont/headscale/issues/2210 for more discussion) has been fixed in the headscale package, but the corresponding assertion here: https://github.com/NixOS/nixpkgs/blob/3f0584a2acf4d24d899c007e8cc5e9d7dd736356/nixos/modules/services/networking/headscale.nix#L562-L571 in the NixOS module wasn't fixed. As a result, this assertion now prohibits configurations which are valid according to the headscale package.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Configure headscale on a NixOS system using the module with (for example) `https://bar.foo.com` as `server_url`, and just `foo` as the `dns.base_domain`.
2. Attempt to build the system. The assertion should be triggered, failing the build.

## Expected behavior

The build should succeed, since the choice of `server_url` and `base_domain` above is valid according to the headscale package as of #358255.

## Notify maintainers

@kradalby @Misterio77

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371821
