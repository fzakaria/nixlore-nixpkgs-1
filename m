From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should we remove the setup hook included with `paxctl`?
Date: Sat, 14 Sep 2024 02:31:18 +0000
Message-ID: <341722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341722
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nixpkgs once supported grsecurity kernels, which implemented the PaX memory protection system as one of its primary features. That support was dropped in 2017 by https://github.com/NixOS/nixpkgs/pull/25277.

The setup hook included with `paxctl` was once part of `stdenv`; it was moved in https://github.com/NixOS/nixpkgs/pull/52661. The hook defined a `paxmark` function, which simply wraps `paxctl` with options commonly used in Nixpkgs.

Should we remove the hook? There are no uses of `paxmark` remaining in Nixpkgs, and it's just some non-standard and not particularly novel code that we need to maintain.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341722
