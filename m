From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `finalAttrs.src.tag` breaks if `src` is overriden to use `rev`
Date: Mon, 12 Oct 2026 20:12:05 +0000
Message-ID: <367739.c6131820829@nixpkgs.nixlore.dev>
In-Reply-To: <367739@nixpkgs.nixlore.dev>
References: <367739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-6131820829
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see where this desire for strong coupling to the internal implementation details of a specific fetcher comes from. Just because it's possible, does not mean it's desirable. If we defined all fetcher internals to be a stable external interface, we'd forever be stuck with whatever implementation details the fetcher had at that time. I don't see how that would be sustainable in any way.

IMHO the `src` interface should only provide a path that can be unpackPhase'd and nothing more. Anything beyond that ought to either be:

- a fetcher-specific implementation detail (and therefore *not* a stable interface to be depended upon from the outside)
- an explicit interface of the package definition

What I mean by the latter is e.g.`passthru.tag`, `passthru.release` or (IMHO even better) an `override`able `callPackage` argument which you then explicitly handle in your mkDerivation call. You could define it to be a valid upstream tag and it'd then be up to whoever desires to override your package to provide something sensible.
