From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: build on darwin
Date: Thu, 23 May 2024 03:59:39 +0000
Message-ID: <311919.c2126186058@nixpkgs.nixlore.dev>
In-Reply-To: <311919@nixpkgs.nixlore.dev>
References: <311919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311919#issuecomment-2126186058
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This needs to be rebased because my PR did get merged

Done. Skipping those tests doesn't seem to be needed anymore with the updated version, I think just because those tests were moved into a different crate which we don't run the tests for.

I also changed `rustPlatform.bindgenHook` to be a Darwin-only dependency, since the only crate that uses `bindgen` is `coreaudio-sys` which is Darwin-specific. I also realised that only AppKit actually needs to be specified as a dependency, since it has all of the other frameworks Ruffle needs as propagated build inputs.
