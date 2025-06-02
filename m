From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv support for compiling Rust packages and crates with architecture extensions
Date: Mon, 02 Jun 2025 19:24:48 +0000
Message-ID: <412763.c2932142427@nixpkgs.nixlore.dev>
In-Reply-To: <412763@nixpkgs.nixlore.dev>
References: <412763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412763#issuecomment-2932142427
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that only controls the actual underlying architecture, and not the micro arch/vector extensions (that is done with target features), [see here for some more info](https://doc.rust-lang.org/reference/conditional-compilation.html#target_arch) and [here](https://doc.rust-lang.org/cargo/reference/environment-variables.html#configuration-environment-variables:~:text=CARGO_CFG_TARGET_FEATURE%3Dmmx%2Csse%20%E2%80%94%20List%20of%20CPU%20target%20features%20enabled). Unfortunately Rust does not document this well, but an extra set of configuration options is needed here to provide compilation with vector extensions. We could model after the gcc options, by which I mean having the user specify on of the architectures defined in `nixpkgs` and then correctly setting the corresponding cargo options, but this does not match Rust's model of compiling with vector extensions, and so we should consider a new configuration option as well
