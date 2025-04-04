From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 04 Apr 2025 15:41:39 +0000
Message-ID: <395991.r2743396261@nixpkgs.nixlore.dev>
In-Reply-To: <395991@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#pullrequestreview-2743396261
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, to oversimplify: the main change here is that `/etc/nvim/sysinit.vim` will be sourced before the wrapped config.[^1]

That's a breaking change, since some users may be relying on system config being ignored.

IMO neither approach is “better,” and either may be more suitable depending on the situation and the user's intention.

I could be persuaded either way regarding which approach is better for _most_ users and should be used by the wrapper; or if both techniques were supported, which should be the default behaviour.

[^1]: and support for the `exrc` option, but I _was_ oversimplifying
