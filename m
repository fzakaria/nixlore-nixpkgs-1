From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: synthetic buildPlatform
Date: Mon, 23 Oct 2023 20:38:48 +0000
Message-ID: <262721.c1775983060@nixpkgs.nixlore.dev>
In-Reply-To: <262721@nixpkgs.nixlore.dev>
References: <262721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262721#issuecomment-1775983060
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A radical departure would be to have derivations that only mount _immediate_ children in the sandbox.

This is way cool.  Yes, the hygiene issue bothers me too.

> But if we had our own interpreter, and hooked it up with Nix daemon, it could be a special trusted component which alone is allowed to traverse dependencies to resolve all the `DT_NEEDED`.

However keep in mind that whatever interpreter hack we use, it needs to be implemented and maintained (by us) for every libc that we support as a buildPlatform.  So e.g. glibc, musl, darwin, and probably others.

Allowing only an otherwise-invalid `EI_OSABI` is definitely a one-liner (`if (ES_OSABI==NIXPKGS_VOODOO) return true; else return false;`).  Do you think there is a similarly simple and maintainable way to implement this "alone is allowed to traverse dependencies to resolve all the `DT_NEEDED`."

> The biggest problem with this is loading shared objects.

Aren't setup hooks an even bigger problem?

I'd love to get rid of setup hooks though.
