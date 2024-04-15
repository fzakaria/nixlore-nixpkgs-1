From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: document upkeep process
Date: Mon, 15 Apr 2024 20:35:29 +0000
Message-ID: <298479.c2057759682@nixpkgs.nixlore.dev>
In-Reply-To: <298479@nixpkgs.nixlore.dev>
References: <298479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298479#issuecomment-2057759682
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@euank Thanks for correcting me. As always, glad to have you here!

I've reached a new understanding:

As contributors are limited. To be realistic. The criteria should not rely on individual contributors doing **timely work**.

Basically:
- The pace of removal should match the pace of back-porting.
- After release, all versions from `unstable` that exist in `stable` should be removed.

Currently, for example, would mean:
* `k3s_1_27` would be removed because it exists in `stable`.
* `k3s_1_28` would be kept because it doesn't exist in `stable`. Unless, `k3s_1_28` gets ported to `stable`, then, it should be removed.

This way **special upkeep** for `stable` is optional (desirable, but not mandatory).
From `unstable`, back-porting should be triggered as usual. On failure, the maintainer gets to decide what to do.

Back-porting to stable speeds up package removal. With increased back-porting contributions, version removal will speed up **naturally**. It seems, this criteria **naturally** works for all situations.

I'm against forcing an **external artificial** deadline for packages, while not having the manpower to keep up with such level of contributions. As the package gets used more, new contributors may contribute and then the quality/speed of upkeep will improve naturally. We can't force better output than this. I honestly cannot keep up with much more than what I do already. If some package goes EOL, we have to be realistic. It is just debt that doesn't get solved by a deadline. Polar thinking is bad.

On agreement, I may open a PR fixing documentation with this new understanding.
