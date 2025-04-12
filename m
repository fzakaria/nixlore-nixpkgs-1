From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix withCFlags
Date: Sat, 12 Apr 2025 11:33:36 +0000
Message-ID: <393458.c2798795766@nixpkgs.nixlore.dev>
In-Reply-To: <393458@nixpkgs.nixlore.dev>
References: <393458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393458#issuecomment-2798795766
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought `NIX_CFLAGS_COMPILE` were an environment variable taken by the patched/wrapped. Is it?

Yes, it is currently used as an environment variable by the CC wrapper. That's because it needs to pass the boundary between stdenv and the wrapper - different process, so just a bash variable won't work. This means, that every `NIX_CFLAGS_COMPILE` set outside `env` will **not** work with `__structuredAttrs`.

Now, imho, we have two ways out:
- Move all those to `env.NIX_CFLAGS_COMPILE` and only support that.
- Make `NIX_CFLAGS_COMPILE` a non-environment variable, i.e. somehow make sure it's passed to CC wrapper through a different channel than environment variables. This would then make it a "regular" drv arg, which would be supported with both structuredAttrs and without. Although.. that would require the reverse migration, i.e. all `env.NIX_CFLAGS_COMPILE` would need to be come regular arguments again. And the capitalized naming would also not be very good anymore...

I don't have a concrete proposal for the latter and while the former is some migration effort, it's probably the more sensible option.

In any case, that means that we should not do what is proposed in this PR, i.e. we should not support both `NIX_CFLAGS_COMPILE` with and without `env.`.

---

Once we agree that `NIX_CFLAGS_COMPILE` should always be in `env`, we need to discuss the format of `env`. Should you only be able to pass strings to stuff in `env` - or should you have more "structured" options available as well, like lists? The current PR explicitly supports lists for `env.NIX_CFLAGS_COMPILE` as well - and I think we should not do that either.

The whole mess around structuredAttrs originated exactly in this: Without structuredAttrs, structured nix-level drv args were passed as environment variables in bash. This caused all the problems! With the invention of both structuredAttrs (for drv args) and `env` for **environment variables**, which are by definition only string, the mess ~~was~~ will eventually be cleaned up.

Thus, I think we should be very explicit and **only** accept pure string in `env.NIX_CFLAGS_COMPILE` (and all other `env.*`).

TLDR: I don't think we should do what is proposed here at all.

----

The problem statement is this:

> Some derivations set NIX_CFLAGS_COMPILE directly as args (i.e. not in env) which results in

Which is exactly the thing that we need to clean up, also for structuredAttrs support, as mentioned above. Let's just get rid of that and `withCFlags` will work as well.
