From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: envoy: with `wasmRuntime` set to v8 (upstream default) or wasmtime fails to build
Date: Tue, 15 Jul 2025 10:25:05 +0000
Message-ID: <425065.c3073058034@nixpkgs.nixlore.dev>
In-Reply-To: <425065@nixpkgs.nixlore.dev>
References: <425065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425065#issuecomment-3073058034
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, officially I only bother to build with wamr because that's what works. I did contemplate not shipping a WASM runtime at all because they're kind of a pain to support.

The main problem is going to be the depsHash changes based on which runtime has been selected, but you're likely to bump into other problems as well - the logic in the envoy derivation is not for the faint of heart.

I'll try and take a look and see if there's anything that can be easily done to support wasmtime or v8, but my recollection is that it was somewhat hellish to get things to build smoothly, and building v8 inflates the build time even more
