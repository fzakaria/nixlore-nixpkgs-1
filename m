From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Wed, 28 Feb 2024 21:47:37 +0000
Message-ID: <282377.c1969975935@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1969975935
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think reverting the change is the way to go, as people who have already updated will now have to roll back those changes.

Yes, that's correct. But you originally dismissed the breakage for those same users as "they know what they're doing". Meanwhile there's a much larger set of users who haven't updated yet or run into this breakage; I see a much greater benefit to prevent breakage for those users rather than the small subset of users who did in fact figure out how to fix the breakage already.

> What we may want to do is actually fix the `environment.etc` module to handle situations like this

That's a totally valid approach, but that's a change with even more impact, that will require even more scrutiny. In the meantime the PW and WP modules will be broken.
