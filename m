From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] How to use linter (`nixf`) to standardize the usage of `with`?
Date: Mon, 29 Jul 2024 08:36:42 +0000
Message-ID: <330563.c2255335506@nixpkgs.nixlore.dev>
In-Reply-To: <330563@nixpkgs.nixlore.dev>
References: <330563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330563#issuecomment-2255335506
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anecdotally, I let nixf-tidy loose on my nixos-config yesterday and refactored away all instances of ambiguous `with` references. Subjectively, I think my code is a lot better for it.

Compare this example before:

https://github.com/Atemu/nixos-config/blob/48a40cecdf2c1212a0e59384ae5bf4b1f6903e97/modules/btrfs/module.nix#L123-L127

vs. after:

https://github.com/Atemu/nixos-config/blob/3ef3385eebbf02b65fce1f3f3d68a1ed52ccf3e9/modules/btrfs/module.nix#L121-L127

Not relying on `with` forced me to write better code here and I think that's a good thing.

I don't think strict `with` linters should be enabled in Nixpkgs by default though as there is wayy to much precedent for it and I don't see a *pressing* need to have people be forced to change this.  
What we could do however is enforce it for new files and files that passed the check before, similar to the recently introduced formatting check.

Enabling strict linter rules generally feels like the sort of thing that would require an RFC to me but OTOH I also feel like, if there are very good reasons for the rules, we should just try them out. If a significant amount of people take significant issue with that and/or have strong opinions on it, we can always remove the check again and only then bother with an RFC.
