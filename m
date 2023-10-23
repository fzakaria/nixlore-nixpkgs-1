From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synthetic buildPlatform
Date: Mon, 23 Oct 2023 17:01:22 +0000
Message-ID: <262721.c1775629326@nixpkgs.nixlore.dev>
In-Reply-To: <262721@nixpkgs.nixlore.dev>
References: <262721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262721#issuecomment-1775629326
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs I've thought about something similar for this reason, which is that binding mounting the closure of all references of inputs in the derivation sandbox is:

 1. **Slow**: It is a lot of bind-mounts, and there are few obviously good ways to cache the "transitive closure and mount everything" operation.
 2. **Unhygenic**: it allows one dependency to access the deps of another dependency in ways that the builder didn't explicitly authorize.
 
A radical departure would be to have derivations that only mount *immediate* children in the sandbox.

The biggest problem with this is loading shared objects. But if we had our own interpreter, and hooked it up with Nix daemon, it could be a special trusted component which alone is allowed to traverse dependencies to resolve all the `DT_NEEDED`.
