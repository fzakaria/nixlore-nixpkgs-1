From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Tue, 11 Aug 2026 12:45:57 +0000
Message-ID: <420575.c5253353654@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-5253353654
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nix/pull/16285 would solve the rebuilding part

But @LordGrimmauld I'd like to entertain the alternative you're proposing here.

I guess this is not much different in how `dev` output propagates `pkg-config` files and its references to libraries today?

I guess for each `meta` output we could have a `meta.json` with the metadata and a `nix-support/propagated-build-inputs`  with references to the `meta` output of all `buildInput`s ?

That way we get the closure of all metadata of all derivations used in the build; but only if you explicitly build the `meta` output.

I think the idea would work?
