From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libbytesize
Date: Tue, 01 Apr 2025 14:07:31 +0000
Message-ID: <384581.c2769486620@nixpkgs.nixlore.dev>
In-Reply-To: <384581@nixpkgs.nixlore.dev>
References: <384581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384581#issuecomment-2769486620
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Given this is an unmaintained package, it might be a solution, but it's a bit of a last resort: it would be much better to find a way so that the moddate is deterministic.
> > Poking around a little, I found that commenting out `pythonImportsCheck = [ "bytesize" ]` makes the issue go away. It looks like the `pyc` files aren't built until the `pythonImportsCheck` phase. It would be worth double-checking that in a 'regular' python projects, the `pyc` files are likely created during the `build` phase, and perhaps they then get created with a proper static date or fixed up in a later phase. That might be worth looking into further?
> 
> [@raboof](https://github.com/raboof) You're really fast at debugging these things! 😅 I'm currently looking into why Judy is unreproducible on macOS, but I'll definitely explore this later. Thank you for this explanation 👍

Yes, I saw your work in #394620, nice!
