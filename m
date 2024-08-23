From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Fri, 23 Aug 2024 13:35:01 +0000
Message-ID: <332580.c2307109883@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2307109883
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to reproduce and I can confirm that it does cause issues with the new copying. 

tried it on someones config, one outside of nixCats, one inside of nixCats. Same set of plugins(I copy pasted them into the default nixCats template), the other one using pkgs.wrapNeovim [which I mentioned here](https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2287745101) previously in this thread

The only difference in loading between the two methods that would have ANY effect is that nixCats posthumorously removes the queries directories (on accident, because when I wrote it, thats all there was, and it worked fine, and somehow also avoids this issue XD).

the one using nixCats works fine, the other one errored on every keypress on its flake.nix

I believe that if we need to copy them in, we also need to stop nvim-treesitter from vendoring them in for us. Or go back to not copying them in.

Either way is fine with me, but the second one is easier and could be done as a temporary measure as well.

Honestly, idk. I know is a bug, I do not know if it is a better plan to keep the copy and stop nvim-treesitter from vendoring in the queries however it is doing that, or if it is a better plan to revert, but one of the two should be done.

I still am not sure how it is resolving the queries. If I knew that, I would fix it there probably
