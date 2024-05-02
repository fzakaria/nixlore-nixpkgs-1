From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: install the vim plugin
Date: Thu, 02 May 2024 14:46:02 +0000
Message-ID: <308348.c2090694309@nixpkgs.nixlore.dev>
In-Reply-To: <308348@nixpkgs.nixlore.dev>
References: <308348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308348#issuecomment-2090694309
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RyanGibb it looks better overall, but it doesn't make sense to put the `finalAttrs` commit at the end. It makes much more sense to put it before the `withRuby && withVim` commit, as it makes the overall complexity of the diffs much cleaner.

Sure

> No need to mention the idea of duplicating $ruby and $out, if you don't explain why you don't do that :).

But I did explain that we don't do that to avoid duplicating the bindings? I'm not too bothered about this though

> Also, naturally if the finalAttrs commit will be 2nd, it would simply be:

I've rebased and changed the order

> BTW, how can one test this new feature? What exactly I need to run in Vim / Neovim?

Try `vim -c NotMuch`. It might not show anything much without a notmuch index though.
