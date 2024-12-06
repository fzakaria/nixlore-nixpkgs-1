From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stop setting $PAGER by default
Date: Fri, 06 Dec 2024 04:08:51 +0000
Message-ID: <361613.c2522080278@nixpkgs.nixlore.dev>
In-Reply-To: <361613@nixpkgs.nixlore.dev>
References: <361613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361613#issuecomment-2522080278
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `$PAGER` need to be set? Does something break without it set?

It doesn't _need_ to be set but it is helpful when the output is longer than the height of console. As for why it doesn't need to be set and is still set regardless is because that's the standard practice, even on Arch (last I used it).

> Is `$PAGER` supposed to be a user configuration setting? (That is to say, is this a bug on `jujutsu`'s side for assuming `$PAGER` represents the user declared preference?)

`PAGER` can be overridden easily. I do it in the method I recommended, in a shell configuration file, so that no matter what OS I am on, the pager of my choice is used ([how I do it for `EDITOR`](https://gitlab.com/thefossguy/dotfiles/-/blob/12cc996752ecb4b68d53cc31ae7107e3ac5e8be3/.bashrc#L140-147)). You can learn about how `jujutsu` interprets it here: https://martinvonz.github.io/jj/latest/config/#pager

> Is there a way to unset the `$PAGER` from the NixOS configuration? I haven't actually done a deep dive on terminal pagers, and I would prefer it stay that way to be honest. But it's more annoying when `$PAGER` is saying that I specifically want paging done with `less`.

`export PAGER=` (yes, nothing on the right hand side)
