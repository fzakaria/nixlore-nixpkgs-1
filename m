From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv support for compiling Rust packages and crates with architecture extensions
Date: Tue, 03 Jun 2025 06:20:38 +0000
Message-ID: <412763.c2933650399@nixpkgs.nixlore.dev>
In-Reply-To: <412763@nixpkgs.nixlore.dev>
References: <412763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412763#issuecomment-2933650399
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, that only controls the actual underlying architecture, and not the micro arch/vector extensions (that is done with target features)

What I tried to point out was is, that the suggested option is already there. And we might want to be very careful about naming here. It might be super confusing if option A on tool chain 1 means/controls something different than the same option for another tool chain.

If just the parameters that are passed are not yet used, it should be quite easy to add that the the rust toolset in nixpkgs.

If setting the arch for optimizations result in a different option IMHO we should copy that behavior for gcc (so that users can set that on the gcc to).
Otherwise I think it's way harder to understand for people not knowing to many internals of nixpkgs (how things are set) or if they don't know all the toolchains but just want to build optimized binaries.
