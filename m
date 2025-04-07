From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: introduce mkSubmoduleAttrsOption
Date: Mon, 07 Apr 2025 10:32:10 +0000
Message-ID: <396742.c2782859146@nixpkgs.nixlore.dev>
In-Reply-To: <396742@nixpkgs.nixlore.dev>
References: <396742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396742#issuecomment-2782859146
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should go this direction.

- This removes the ability to specify `description` and other relevant attributes. Those will have to be tacked on top with `//` and we have seen with the `types` interface that that's a huge liability in terms of forward compatibility, because we can't control that in any way, except delayed and repeated input validation/defensive programming, which will slow down the module system. (It's why https://github.com/NixOS/nixpkgs/pull/391544 isn't merged yet) Note that `description` is mandatory in NixOS.
- Similarly, you can't specify `attrsWith` this way. Adopting any of its features in modules becomes harder, as you have to manually inline more code. This would add a little barrier for the adoption of changing `<name>` to something more useful like `<fooName>`.
- This adds more unnecessary stuff to learn and remember prolonging the learning curve. (See [Fairbairn threshold](https://wiki.haskell.org/Fairbairn_threshold))
- We'll need to do this again for https://github.com/NixOS/nixpkgs/pull/334680 (the data-not-programming variation of submodule)

Or to summarize it bluntly, we should make better use of these individual things (option, attrsWith, submodule/submoduleWith/record), not incentivize shittier modules.
