From: "TheNeikos" <TheNeikos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft: discourse 3.1.0 backport to nixos-23.05
Date: Sun, 22 Oct 2023 16:44:39 +0000
Message-ID: <262450.c1774140862@nixpkgs.nixlore.dev>
In-Reply-To: <262450@nixpkgs.nixlore.dev>
References: <262450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262450#issuecomment-1774140862
X-GitHub-Login: TheNeikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @TheNeikos, I applied those commits and I think that gets me further.
> 
> However now the tests freeze on the "building discourse-assets-3.1.0" step like this:
> 
> ```
> $ nix build -v -f. nixosTests.discourse
> ...
> building '/nix/store/yny7adpfvnhv9j5a5f7cfap7qasvx6g0-discourse-assets-3.1.0.drv'...
> [1/252/277 built, 260 copied (960.5/961.9 MiB), 259.5 MiB DL] building discourse-assets-3.1.0 (buildPhase):     from /nix/store/x2v29wk5sdpsrn0vcna09rq30v0kijsz-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/lib/sass/embedded/dispatcher.rb:18:in `block in initialize'
> ```
> 
> Is this another obvious problem, or is there a way to get more debugging output from these commands?

You could try running with -L, that should output the log as it’s coming in. And otherwise, you’d have to read what the code does at the position it reports…
