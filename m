From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defaultCrateOverrides: add extraLinkFlags to zlib
Date: Tue, 09 Jul 2024 15:38:18 +0000
Message-ID: <325876.c2218042055@nixpkgs.nixlore.dev>
In-Reply-To: <325876@nixpkgs.nixlore.dev>
References: <325876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325876#issuecomment-2218042055
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically, these `.so` files already have `zlib` in *their* `RUNPATH`, but I assume this information gets lost / is not considered.

A nicer fix would obviously be to restore/introduce such propagation, which should also make it work in imperative `cargo build` invocations.

However, adding to `extraLinkFlags` seems to be the way this is handled for now, and considering it fixes `buildRustCrate`, it's still worthwhile to have it.
