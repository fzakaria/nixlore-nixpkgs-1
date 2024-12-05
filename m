From: "leroycep" <leroycep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stop setting $PAGER by default
Date: Thu, 05 Dec 2024 18:43:27 +0000
Message-ID: <361613.c2521152704@nixpkgs.nixlore.dev>
In-Reply-To: <361613@nixpkgs.nixlore.dev>
References: <361613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361613#issuecomment-2521152704
X-GitHub-Login: leroycep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is not the problem I am trying to report here. I have already added `hide-env PAGER` to my nushell config. The problem is that `jj` was assuming `PAGER` to be user configuration, and NixOS is treating `PAGER` as a default, fallback option. NixOS and `jj` are using the `PAGER` variable for two conflicting things.

What I'm trying to figure out here is how to resolve these conflicting definitions. In my (relatively uninformed) opinion, `jj`'s usage of `PAGER` makes more sense, and I don't understand why NixOS is using it the way it is.
