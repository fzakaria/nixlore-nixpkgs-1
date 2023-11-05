From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Sun, 05 Nov 2023 14:11:42 +0000
Message-ID: <261103.c1793749112@nixpkgs.nixlore.dev>
In-Reply-To: <261103@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#issuecomment-1793749112
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me go on a siderant: I am not a fan of those vim distribs because IMO they sidestep the issue, a (GUI) tool that can help generate a proper neovim config aka sthg like https://github.com/teto/vim-config . Nevertheless they are a good way for newbies to show what is possible. 

> Lvim downloads and builds some of its tools at runtime. Some of these are rust. So not all the language integration will work without cargo.

These distribs make even less sense on nixpkgs IMO because one of their major business is to install software but nix makes it even more reliable. I expect people to run lvim because they want something convenient they dont have to fiddle too much with. In that context, I think it makes sense to lean on providing more software rather than less. I would provide cargo for instance (not in the global PATH, just visible from neovim by wrapping neovim with cargo in its PATH like home-manager does in `programs.neovim.extraPackages`)
