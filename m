From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] doc/build-helpers: fix appimage example where postExtract is used
Date: Tue, 29 Apr 2025 07:44:26 +0000
Message-ID: <402756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402756
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment the combination of `wrapType2` and `extract` with `postExtract` is a bit of a footgun, since the `postExtract` will not apply to the wrapType2 invocation.

Unfortunately using wrapAppImage means you need to add a passthru for src to make nix-update work. The example is fixed to do so.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/402756
base-commit: a1446b1ee110bb44cd9c3b6a0298080d2f85a46d
