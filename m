From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikit: use latest shapely
Date: Mon, 20 Nov 2023 05:34:29 +0000
Message-ID: <268277.c1818258161@nixpkgs.nixlore.dev>
In-Reply-To: <268277@nixpkgs.nixlore.dev>
References: <268277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268277#issuecomment-1818258161
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tried to run [...] and it didn't complain.

That's promising! (And I agree, we should do some investigation into how comprehensive upstream tests are, and if they're not, we should either contribute tests upstream, or add tests to our derivation.)

That said, I'm afraid I still get can't comfortable with upgrading to shapely 2.0+ without understanding the reason for [this commit](https://github.com/yaqwsx/KiKit/commit/14bc40631a5ef781ca42f36ee1e011736d137d39). I can't tell if this upper bound was added out of an abundance of caution, or because something legitimately broke. Furthermore, I wouldn't really want to bother upstream with questions like this, as [they clearly aren't interested in spending any time on shapely](https://github.com/yaqwsx/KiKit/issues/574).

> maybe the better solution is to package shapely 1.8.5 as part of shapely package

I prefer this. In fact, I'm not even sure *why* we packaged 1.8.4 instead of 1.8.5. Perhaps because 1.8.5 was never packaged by nixpkgs (it looks like [we jumped from 1.8.4 to 2.0.0 here](https://github.com/nixos/nixpkgs/commit/f1eaa3f6fb7a26894cc11570d0794ba9707daf55)). Perhaps @matusf remembers?
