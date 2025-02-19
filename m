From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] release: forbid use of `lib.fileset` in Nixpkgs
Date: Wed, 19 Feb 2025 17:08:40 +0000
Message-ID: <369694.c2669255849@nixpkgs.nixlore.dev>
In-Reply-To: <369694@nixpkgs.nixlore.dev>
References: <369694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369694#issuecomment-2669255849
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to be careful about any "bug" framing of this. The desired semantics of store redirection is a non-trivial, and has never been properly designed. IMO the correct approach is to make it so the store cannot be accessed on the root file system at all, which is a https://en.wikipedia.org/wiki/Model_theory vantage point on the fact that the "real store dir" may be any number of places.

If we put in hacks so `/nix/store/....` path literals "just work", I would like to then see a deprecation cycle.

Similarly, the fact that `builtins.filterSource` passes in paths prefixed with the path *to* the filtered located, and not paths *within* the filtered location, was always a bad design. If we hadn't done that, we would not be facing these issues.
