From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beeper: fix post extract commands and prevent updates
Date: Thu, 01 May 2025 19:25:15 +0000
Message-ID: <401415.c2845572338@nixpkgs.nixlore.dev>
In-Reply-To: <401415@nixpkgs.nixlore.dev>
References: <401415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401415#issuecomment-2845572338
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Thanks for the review.
> > > > 👍 generally LGTM
> > > > Q for others - do you think `passthru` or `inherit` is better in this case?
> > > 
> > > 
> > > What do you mean with with passthru or inherit? I'm using inherit to add src to the passthru attributeset?
> > 
> > 
> > Does `inherit src` perform the same function as the `passthru...` [here](https://github.com/NixOS/nixpkgs/pull/399356/files#diff-bf6213ad9dc466531c6d12900cecf7ea911381068704896608f6264161bb5302R105-R111)?
> 
> I would say yes. `inherit src` is like `src = src`. That means in both cases `passthru.src` is set and nix-update can access it via `pkgs.beeper.src`. Your reference also sets `pname` and `version` otherwise they produce the same result.
> 
> See https://nixos.org/manual/nixpkgs/stable/#chap-passthru and https://nix.dev/manual/nix/2.24/language/syntax#inheriting-attributes
> 
> If that doesn't answer your question you could clarify what you mean.


EDIT - my mistake, just realized I misread the nesting as `inherit src` being one level higher  :laughing:

Very nice work, look forward to this being merged!
