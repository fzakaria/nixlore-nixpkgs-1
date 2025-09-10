From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove .envrc
Date: Wed, 10 Sep 2025 12:17:41 +0000
Message-ID: <325793.c3274695164@nixpkgs.nixlore.dev>
In-Reply-To: <325793@nixpkgs.nixlore.dev>
References: <325793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325793#issuecomment-3274695164
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But, to be clear, I still disagree your workflow is more impacted than that of others who either don't want to use direnv at all or want their custom envrc file.

This part I don't understand, yet. Those who don't want to use `direnv`.. should not *have* `direnv`?

It seems to me to be very much an edge-case for someone to explicitly install `direnv` - but then not wanting to use it?

> You still need to run `direnv allow` for every new worktree (unless you reuse a fixed set of worktree directories but I think it's fair to say we're straying further and further off the common path). Changing that to `cp/ln -s your/canonical/.envrc . && direnv allow` does seem like a reasonable ask.

While a git hook automatically copying and allowing *would* work, I find it rather scary. I find it more reasonable to propose a git hook for *your* use-case, that would automatically `direnv deny`. This seems much safer in general.
