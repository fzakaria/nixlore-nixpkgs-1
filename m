From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove references also in CA-derivations
Date: Mon, 25 Nov 2024 17:11:21 +0000
Message-ID: <354451.c2498584553@nixpkgs.nixlore.dev>
In-Reply-To: <354451@nixpkgs.nixlore.dev>
References: <354451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354451#issuecomment-2498584553
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The same thing that is required to have `disallowedReferences` here in the first place.
> 
> The `disallowedReferences` here doesn’t change anything about the derivation outputs. It just implements an _assertion_ that the resulting package doesn’t carry an unnecessary reference to the bootstrap JDK. If it does when `ca-derivations` are turned on, that seems to point to a problem that we shouldn’t just hack around?

Why do you think it is an assertion? If I read https://github.com/NixOS/nixpkgs/pull/211783 correctly, it _actually_ removes the reference completely from the output. Following up on that https://github.com/NixOS/nix/issues/4629#issuecomment-1413401978 states that the `disallowedReferences` will not work for ca derivation. The comment from the closed PR which tried to fix it #214044 states 
```
# We exclude Content Addressed derivations as they need to instantiate
# the store path after the derivation is built. Thus discarding
# context does not help in getting rid of the reference.
```

As @thufschmitt said in  https://github.com/NixOS/nix/issues/4629#issuecomment-2036138028 this is probably a wontfix in `stdenv.mkDerivation`

Ergo this needs the `removeReferencesTo`  fix
