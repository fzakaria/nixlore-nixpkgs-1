From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Mon, 21 Apr 2025 22:26:42 +0000
Message-ID: <400649.c2819620167@nixpkgs.nixlore.dev>
In-Reply-To: <400649@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#issuecomment-2819620167
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question:

Should the arguments be added before the --add-flags and --append-flags arguments, or after?

Because the new ones are more reliably escaped, I put them before, but there could be an argument made for either way.

For example, maybe for `-x` style flags, --add-flags is slightly nicer because you can add a bunch of them, and they often need to go first, so having --add-flags be first instead might be better?

Interspersed is not the way to go due to not being possible in the makeBinaryWrapper implementation without reworking it extensively (or adopting my previous PR)

But a good argument could be made about whether they should be before or after their plural counterparts, and I would appreciate if that argument were to occur before this is merged rather than after!

Edit:

It should definitely be after, both for the reason I give above, and to avoid any possible breaking changes at all.

If we wish to do interspersed, I need to parse the arguments for --add-flags in makeBinaryWrapper like in the other PR.

Another option. we allow their implementations to drift further. Intersperse them in the shell wrapper, and add them after in makeBinaryWrapper.

Edit2: I suppose the last option would be only adding the extra option to makeBinaryWrapper because makeShellWrapper doesnt really need it? Edit3: chose this option. makeShellWrapper has no need for an --add-flag
