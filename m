From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-option` needs rewriting
Date: Mon, 20 May 2024 14:04:13 +0000
Message-ID: <293543.c2120530880@nixpkgs.nixlore.dev>
In-Reply-To: <293543@nixpkgs.nixlore.dev>
References: <293543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293543#issuecomment-2120530880
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa perhaps surprisingly, but not really as far as I could tell... I think since the bulk of the time is probably in evaluating your config anyway (so the `options` tree from it can be traversed). When timing on `nixso-option -r systemd >/dev/null` it's about the same on my system between the two versions

I think the biggest drawback is with recursive mode when errors are raised evaluating an option's value.. in the current/C++ version, the full stacktrace of each error is included as the "value" in the output; in the nixlang I `builtins.tryEval` and show it as just `«error»` for errors that can be caught... but for errors that we can't catch, it bubbles to the top-level and replaces the entire output of course

the other thing is the lack of streaming output, which is a bit of a bummer (since I build up a list of output lines and join with newline), but not sure how big a deal it is in practice

the upshot is that `nixos-option -r users.users.yournick` does the right thing instead of segfaulting though :p
