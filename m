From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `glycin-loaders.glycinPathsPatch` does not work with `fetchCargoVendor`
Date: Wed, 11 Dec 2024 23:41:28 +0000
Message-ID: <364390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364390
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`glycin-loaders.glycinPathsPatch` currently assumes the `glycin` crate is located under `${sourceRoot}/vendor/glycin/`, where in reality under `fetchCargoVendor` it would look more like `/build/${pname}-${version}-vendor/glycin-${glycinVersion}/`. This path is already exposed under the `cargoDepsCopy` variable, and the patch simply has to be changed to use it.

But to me, needing to manually add a patch is already kind of awkward — I think it would be better if we simply used a setup hook to add a patch phase automatically whenever `glycin-loaders` is used

## Notify maintainers

@NixOS/gnome 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364390
