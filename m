From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: Write config.toml not config
Date: Sun, 23 Jun 2024 21:44:44 +0000
Message-ID: <321095.c2185332156@nixpkgs.nixlore.dev>
In-Reply-To: <321095@nixpkgs.nixlore.dev>
References: <321095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321095#issuecomment-2185332156
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you try busting the hash with `lib.fakeHash` to ensure the hashes were the same before and after?

Ah nope.

> > Hmm I'm confused about the revert though, I didn't have any need to update the cargo hash in commitmsgmft and had successfull build/test there.
> 
> This is exactly why FOD hash changes are so problematic — Nix won't ever rebuild a FOD it's built before, so you don't get to find out your FODs are broken for other people unless they tell you.

Yep it makes sense now. I was only having issues with commitmsgmft tests.

I did end up rebuilding icedtea-web iirc and that ended up rebuilding Firefox and a bunch of other stuff, but I suppose that is the same situation...
