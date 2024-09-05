From: "shaver" <shaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: less error on default configuration if missing vim on path
Date: Thu, 05 Sep 2024 22:04:36 +0000
Message-ID: <319128.c2332705342@nixpkgs.nixlore.dev>
In-Reply-To: <319128@nixpkgs.nixlore.dev>
References: <319128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319128#issuecomment-2332705342
X-GitHub-Login: shaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would make us nvimmers work better, but would still leave the whole thing wildly impure. It would solve my problem, but I'm not sure it's the right way to leave the `less` package set up.

But then, maybe "pull in its own copy of vim that has to be configured with the same plugins and such so that it looks right for the user" isn't the right way either!

Is this impurity any worse than running `$EDITOR` for a git commit? Maybe we give the `less` package a way to configure which editor to use for colorization, or maybe we just check `$EDITOR` and call the right one/none for a few known editors? Whoever wants to colorize through nano or emacs can make it more general. 😀 

(Or: `programs.less.colorizeWithEditor = "auto/vim/nvim/none"`?)

I'm happy to do the work (once I figure out how...), I just want to make sure I'm not leaving it even worse...
