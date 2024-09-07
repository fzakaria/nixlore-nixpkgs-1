From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.anything: remove custom logic for lists
Date: Sat, 07 Sep 2024 13:00:37 +0000
Message-ID: <340202.c2335179829@nixpkgs.nixlore.dev>
In-Reply-To: <340202@nixpkgs.nixlore.dev>
References: <340202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340202#issuecomment-2335179829
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> while allowing lists with identical values to be merged.

How do we know that's the user intent, and what if the list is not interpreted as a set by the configuration system this is used for?

I must have learned since then, because I don't think `anything` should be used for anything at all, and that makes me somewhat indifferent about changes to it.
Maybe this causes the breakage that people need to convince them to switch to accurate types? Or is that too cynical and chaotic?

What if we keep failing in cases where no semantics has been specified for lists, and add `anythingWith { lists = "set-like"; }` for making that explicit? That way we can also support the current implementation, and an alternative `lists = "sequence";` that appends in `mkOrder` order.
We could also use that function for other parameters, like for a lazier `anythingWith { lazyAttrs = true; }` or something, to use `lazyAttrsOf` (or vice versa if I'm mistaken; new parameter regardless).

Of course that's not all for this PR, but I think it'd be good for this PR to create `anythingWith`.
