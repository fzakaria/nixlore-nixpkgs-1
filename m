From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Thu, 05 Jun 2025 23:04:23 +0000
Message-ID: <408414.r2902870503@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#pullrequestreview-2902870503
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, great contribution! In your PR description you said that it heavily abuses IFD. Is that still the case? Chances are low that anyone wants to merge this if it still contains IFD.

I did some nits below, but overall this saves ~1600 LOC and makes the maintainer's experience a whole lot better! Thanks!

> Is there a strong argument for supporting multiple grammars for a single language?

I don't think so, AFAIK most grammars live under `tree-sitter` or `tree-sitter-grammars` anyways on github. So the rule of thumb is that the grammars are first-class. I can't even think of a reason why someone would want to create their own version of, say, `tree-sitter-markdown`, that differs enough so that it both (a) doesn't/can't get upstreamed in some way and (b) needs to be packaged in nixpkgs ...

~~Oh, and also, this should probably go into `staging` as this would most likely trigger a rebuild of the grammars and results in 500-1000 rebuilds...~~ nevermind I guess: https://github.com/NixOS/nixpkgs/pull/414233#issuecomment-2947052961
