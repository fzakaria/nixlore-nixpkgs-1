From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Sat, 17 Aug 2024 22:31:33 +0000
Message-ID: <335110.c2295013291@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#issuecomment-2295013291
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we make this an error instead of a warning?

Imho, using `*Array` in nix code (with or without structured attrs, really...) is not what this was intended for. I can currently see 3 cases of it's usage:
- Sometimes, it can be replaced with it's non-Array variant.
- Sometimes, it is a workaround to get spaces into the argument (similar to sudo). This is what structuredAttrs is for.
- `pytestFlagsArray` and `unittestFlagsArray` work similar to their non-Array variants, because there is code in python's setup hooks to make it so, IIUC.

All of this is is pointless, if we can support structuredAttrs properly.

Let's do this:
- Merge #334973 to avoid more breakage for now.
- Push hard for structuredAttrs to work everywhere.
- Move all existing uses away from `*Array`.
- Remove `*Array` entirely via this error here (and remove from hooks, too).

If you want to go ahead with the warning instead, let's make it have the "this will be an error in the future" bit from #334973, too:

> concatTo(): configureFlagsArray is not declared as array, treating as a singleton. This will become an error in future
