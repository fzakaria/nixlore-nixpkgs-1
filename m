From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokieli: 0-unstable-2024-09-23 -> 0-unstable-2024-12-12
Date: Fri, 04 Apr 2025 10:06:10 +0000
Message-ID: <395804.r2742450952@nixpkgs.nixlore.dev>
In-Reply-To: <395804@nixpkgs.nixlore.dev>
References: <395804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395804#pullrequestreview-2742450952
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `packageJSON` causes an [Import from derivation](https://nix.dev/manual/nix/2.26/language/import-from-derivation) (IFD), which is not allowed in Nixpkgs for performance reasons (thanks @OPNA2608 for the hint), and that's why CI fails. As such, we'll convert this derivation to use `stdenv.mkDerivation` instead of `mkYarnPackage` (see [the documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#yarn-javascript-yarn) for an example of how this will look).
