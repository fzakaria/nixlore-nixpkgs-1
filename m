From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.tests.modules: create nix-unit test scaffolding
Date: Wed, 12 Feb 2025 11:19:08 +0000
Message-ID: <381342.c2653418525@nixpkgs.nixlore.dev>
In-Reply-To: <381342@nixpkgs.nixlore.dev>
References: <381342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381342#issuecomment-2653418525
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a pairing of `nix-unit` for each of them

This could be done by having version conditionals using `nix.version` in the `nix-unit` package function.
Even `src` could be conditional. This way we don't have to add multi-version support upstream with CPP conditionals.

That way the existing `lib/tests/release.nix` stuff can create `nix-unit`s by calling `nix-unit.override { inherit nix; }`.
