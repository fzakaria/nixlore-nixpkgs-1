From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve `nerd-fonts` version handling
Date: Thu, 02 Jan 2025 04:10:54 +0000
Message-ID: <370117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370117
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a bit late to the party, but I just noticed #354543. This is a bit pedantic, but I think that this PR "went too far" in treating individual `nerdfont` fonts as separate packages. Also, this PR broke my (admittedly fairly niche) use case.

---

Before this PR, `nerdfonts.version` used to refer to the revision of the `nerdfonts` repo, but now individual fonts are contained in their own derivations and `nerd-fonts.{font_name}.version` is now either the version of the original **UNPATCHED** font or `0-unstable-{release_date}` for fonts that don't have their own versions. I think, that this change isn't very good. I am not sure, if the version of the original unpatched font is even relevant in this case.

AFAIK, the unpatched source fonts aren't updated all that frequently. As it currently stands, we are risking a situation where bumping the `releaseInfo.tag_name` version in nixpkgs is likely to produce a font with different glyphs/metadata despite having the same apparent "version" in the nix store.

I think that it makes much more sense to track the release versions of the `nerdfonts` repo. At most, maybe the original font version could be included at the end. Additionally, I think that we should include a `nerdfonts-` prefix in the resulting derivation name, so that it could be more easily distinguished from non-patched fonts. So instead of `ubuntu-mono-0.80`, the full derivation name should be something along the lines of `nerdfonts-ubuntu-mono-3.3.0-0.80`.

Also, I think there might be a similar problem with the license attribute. The code in `convert-license.nix` only takes into account the license of the original font, but the code in the `nerdfonts` repo itself is licensed under MIT. This doesn't seem to be currently represented in the `license` attribute.

---

The official releases for `nerdfonts` don't currently include the helper scripts and metadata that is stored in `bin/scripts/lib` in the repository. I have a custom derivation that performs a sparse checkout of the correct revision of the GitHub repository in order to obtain those scripts (this is the "niche use case" I mentioned in the beginning).

But now, since `nerd-fonts.{font_name}.version` is no longer a thing, getting the correct `nerdfonts` repository revision/tag in nix code is now quite inconvenient. Right now, I am doing
```nix
(lib.trivial.importJSON "${inputs.nixpkgs}/pkgs/data/fonts/nerd-fonts/manifests/release.json").tag_name
```
but I would strongly prefer it if you could expose the `tag_name` directly in the code (perhaps as a passthru attribute?).

## Notify maintainers

@rc-zb @doronbehar 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370117
