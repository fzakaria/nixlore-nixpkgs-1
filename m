From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Mon, 04 Aug 2025 16:05:59 +0000
Message-ID: <406555.c3151377754@nixpkgs.nixlore.dev>
In-Reply-To: <406555@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#issuecomment-3151377754
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> now with #426629 this would fail CI, as OCaml packages use a throw to chech which version they are compatible with Any idea how this could be otherwise handled in ocamlPackages so that it conforms to the better ci?

I dealt with a similar cases in #426640 for `luaPackages`. I also have a local branch looking into more of these kinds of errors for `python3Packages`, which makes heavy use of `disabled` as well. I was experimenting with marking `disabled = true` packages as `meta.broken` at the same time. Depending on where the assert is placed, this could already be enough.

I'm still investigating these things myself, so there's not a 100%-ish "do it like this" answer, yet. Open to suggestions, too.
