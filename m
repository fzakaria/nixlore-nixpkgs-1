From: "Eisfunke" <Eisfunke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mastodon package will break on next release due to change to yarn lockfile v2
Date: Thu, 01 Feb 2024 23:03:39 +0000
Message-ID: <277697.c1922445558@nixpkgs.nixlore.dev>
In-Reply-To: <277697@nixpkgs.nixlore.dev>
References: <277697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277697#issuecomment-1922445558
X-GitHub-Login: Eisfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, uh, that's a little more complicated then.

You could either create a patch file with the fix and only the fix and apply that via `patches` in an override. The [actual fix commit](https://github.com/mastodon/mastodon/commit/1726085db5cd73dd30953da858f9887bcc90b958) is quite small, so that should work without bigger problems.

Or you could use a workaround the lockfile problem itself., which isn't *that* hard, but requires some custom copy-pasted-and-modified code. E.g. you can take a look at what I did for my glitch-soc package [here](https://git.eisfunke.com/config/nixos/-/commit/2bfd28ad0d213b98b77ca330ece0bed5e1147e1b). I stole that fix mostly from [here](https://git.catgirl.cloud/999eagle/dotfiles-nix/-/commit/d7eb0c761ad7cb89bb2cfedeb6730dcb8f7710bd).

I hope that helps somewhat :)
