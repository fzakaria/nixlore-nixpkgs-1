From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `finalAttrs.src.tag` breaks if `src` is overriden to use `rev`
Date: Sun, 19 Apr 2026 20:05:04 +0000
Message-ID: <367739.c4276711710@nixpkgs.nixlore.dev>
In-Reply-To: <367739@nixpkgs.nixlore.dev>
References: <367739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-4276711710
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen many people nitpicking in PR reviews and referring to this issue.  In my opinion, I think in terms of correctness, failing is the correct behavior.  Suppose a package's `meta.changeLog` is set to refer to a tagged commit, and the user overrides `src` to `rev` instead.  `meta.changeLog` **should** fail, because it's not the changelog for the new overwritten `rev`, meaning in order to for it to be correct, the user should also override `meta.changeLog`.

It would be cool if Nix natively supports ADT like Haskell, so we can use a variant type for this kind of problem.  There's also https://github.com/shlevy/nix-adt, which is abandoned for a long time.
