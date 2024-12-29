From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: release notes:one page per version
Date: Sun, 29 Dec 2024 10:06:19 +0000
Message-ID: <369055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369055
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Reading the release note are an important step of upgrading, so following the links to, say, https://nixos.org/manual/nixos/stable/release-notes.html#sec-release-24.11, is important. But the release notes for one version are large, and users might Ctrl-F to look for specific issues (e.g. the `sound.` option deprecation).

With the current setup, the release notes of all versions are on the same page, with just anchors for each version, and as you scroll through or jump to a search hit, it is basically impossible to tell which to version the current section corresponds.

Also this page just grows very large with more and more releases.

## Proposal

It seems that this would be improved by having each version’s release notes at a level of the hierarchy that will give it their own page in the HTML rendering. This is for example, how GHC does it (https://downloads.haskell.org/ghc/latest/docs/users_guide/9.12.1-notes.html), although they also remove old versions from the docs, which I would not advocate for.

There is the issue of old links breaking that needs to addressed. I’d hope that https://nixos.org/manual/nixos/stable/release-notes.html remains and becomes a short page with just the links to the pages for each release, so maybe not too bad. A more advanced backward-compatible solution would include some JS on that page that rewrites the hash anchor to the new location. Or only subsequent releases get their own html-page-level handling, and old release notes remain where they are.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369055
