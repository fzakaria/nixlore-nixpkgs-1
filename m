From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 21.0.0 -> 21.0.1
Date: Sun, 26 May 2024 09:12:56 +0000
Message-ID: <313752.c2132147574@nixpkgs.nixlore.dev>
In-Reply-To: <313752@nixpkgs.nixlore.dev>
References: <313752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313752#issuecomment-2132147574
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk: rebased on top of https://github.com/NixOS/nixpkgs/pull/314409. I could also reproduce the issue about rust-lld in x86_64, so I have relaxed the `doCheck` condition.

Besides this -- added a note about it, -- the SIMD requirements for x86_64 were relaxed on https://github.com/bytecodealliance/wasmtime/commit/0c980788ae77d2fe5198352673370168675da749, so that SSE3 and SSSE3 were no longer necessary for lowering.
