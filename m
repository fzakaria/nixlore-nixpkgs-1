From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: don't repeat the keep_going argument
Date: Sat, 30 Nov 2024 11:24:56 +0000
Message-ID: <360287.c2508928807@nixpkgs.nixlore.dev>
In-Reply-To: <360287@nixpkgs.nixlore.dev>
References: <360287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360287#issuecomment-2508928807
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the alternative would be to change the default of `--keep-going` but then we'd need a way to negate the option (is that even possible with the old script?) 
> 
> (Sorry, I accidentally edited your post, I just landed after 15 sleepless hours on an airplane) 

We can actually just merge the options, e.g. `**(flake_build_args | {"no_link": True})` or even easier, `flake_build_args["no_link"] = True`.

But yes, we would need something to negate the option, and I find it more consistent to just remove as you did.

I think `nixos-rebuild-ng` is a good place to remove the inconsistencies of the old CLI too.
