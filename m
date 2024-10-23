From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang: skip the `-nostdlibinc` patch on Darwin; ld64: search standard library locations
Date: Wed, 23 Oct 2024 17:01:32 +0000
Message-ID: <349555.c2432878289@nixpkgs.nixlore.dev>
In-Reply-To: <349555@nixpkgs.nixlore.dev>
References: <349555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349555#issuecomment-2432878289
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot about the wonders of bootstrap compilers 🫠 This should be good to go code‐wise now, but waiting on @reckenrode to run some builds.

@alyssais Hopefully the new conditional is okay? It’s definitely not the right thing, but Linux‐to‐Darwin cross has way bigger blockers right now and I’d prefer to resolve this by working on obviating the need for the patch in the first place. I’ve left a TODO to that effect so that it’s clear that the long‐term.

@RossComputerGuy Just wanted to double‐check you’re okay with merging this before the 25th. The behaviour for the compilers used within standard Nix derivations should be unchanged and therefore non‐breaking. There are very marginal situations involving using unwrapped compilers used outside the Nix sandbox with libraries installed through Homebrew present on the system where this could result in a backwards‐incompatible change of behaviour, but unwrapped unsandboxed compilers are leaky and weird to begin with and I think that hopefully we can consider this within the spirit of the release‐critical packages policy. Not merging this would result in all Rust packages using `bindgen` to access macOS SDK headers breaking in a regression from 24.05, requiring us to hack around it for an entire release cycle.
