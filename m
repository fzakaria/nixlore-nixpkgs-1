From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 04 Apr 2025 20:00:42 +0000
Message-ID: <395991.c2779628626@nixpkgs.nixlore.dev>
In-Reply-To: <395991@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#issuecomment-2779628626
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, to oversimplify: the main change here is that `/etc/nvim/sysinit.vim` will be sourced before the wrapped config.[1](#user-content-fn-1-1fc86e8ada9923692179247ec0e35bf3)
> 
> That's a breaking change, since some users may be relying on system config being ignored.
> 
> IMO neither approach is “better,” and either may be more suitable depending on the situation and the user's intention.
> 
> I could be persuaded either way regarding which approach is better for _most_ users and should be used by the wrapper; or if both techniques were supported, which should be the default behaviour.
> ## Footnotes
> 
>     1. and support for the `exrc` option, but I _was_ oversimplifying [↩](#user-content-fnref-1-1fc86e8ada9923692179247ec0e35bf3)

I dont necessary want to add a "use viminit" option to toggle between -u and VIMINIT just to avoid breaking changes where people were relying on the program not working correctly.

You are right, it is a debate whether --set or --set-default is better. Thats up to the majority opinion on this PR.

I think I like set-default better, but Im also not super sure. Its not like there is an easy way to get the path to the old init when you overwrite the VIMINIT variable in this wrapper, so its of limited utility

What it does do is make it easier to use pkgs.neovim as if it were pkgs.neovimUnwrapped.
