From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] doc/interoperability: new chapter and section on CycloneDX
Date: Sun, 02 Jun 2024 08:46:10 +0000
Message-ID: <316626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316626
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a section to the Nixpkgs manual describing a taxonomy for putting Nix info in CycloneDX SBOMs.

When this is merged and published it would be linked into the list of [official taxonomies](https://github.com/CycloneDX/cyclonedx-property-taxonomy).

The normal way to do this is to create a separate Github repo with an administrative working group, but that's a bunch of noise and overhead that we don't need. By putting this information into Nixpkgs we version it with the releases and we can oblige anything in Nixpkgs that deals with these SBOMs to use the taxonomy that is the manual.

This change adds a new *Interoperability Standards* chapter to the manual because I couldn't find an existing chapter that was appropriate. I don't have a strong opinion on how the manual should be structured.

I have experimented with using the SBOM JSON as an intermediary format that can be used to build a Nix package - [build-nim-sbom.nix](https://git.sr.ht/~ehmry/nim_lk/tree/buildSBOM/item/build-nim-sbom.nix).

If this works then ideally upstream projects that adopt SBOMs can have Nix information injected into them in an automated way that provides a reproducible Nix package, without requiring whoever is responsible for maintaining the SBOM be able to read and write Nix expressions.

This has implications for [Genealogos](https://github.com/tweag/genealogos) so it should be reviewed by its developers.

Pinging @NixOS/documentation-team.

Ref https://github.com/tweag/genealogos/issues/58

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/316626
base-commit: a2945d1f1108669a0e9c0d7f20529b7f6fdbb05e
