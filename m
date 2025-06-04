From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv support for compiling Rust packages and crates with architecture extensions
Date: Wed, 04 Jun 2025 16:18:27 +0000
Message-ID: <412763.c2940634257@nixpkgs.nixlore.dev>
In-Reply-To: <412763@nixpkgs.nixlore.dev>
References: <412763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412763#issuecomment-2940634257
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a starting point, here's [a somewhat ugly patch](https://github.com/DieracDelta/flakes/blob/95f41a356a4f9aaa6b77ff66629e202c65bdb865/PATCH) that does the overriding. I *think* this avoids the rebuilding issue that adding to `config` introduces? Not sure, will need to look further. You could conceivably introduce a `target-cpu` attribute in the `rustConfig` that adds the flag in the same place as `RUSTFLAGS` is added. I have no idea if this is idiomatic or makes sense. Would love some feedback!

As a sidenote: It may be worthwhile understanding how haskell does this. It seems like their overriding options are pretty direct (e.g. you can directly override `configureFlags` etc for haskell derivations, making it trivial to add in the cpu specific flags). I haven't fully grokked why this works, yet. it seems like [this](https://github.com/DieracDelta/flakes/blob/95f41a356a4f9aaa6b77ff66629e202c65bdb865/flake.nix#L133) works, but I still need to finish testing it.
