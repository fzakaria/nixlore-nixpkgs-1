From: "plietar" <plietar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Fix building cross-compilers for no_std targets.
Date: Thu, 04 Jan 2024 12:49:18 +0000
Message-ID: <278671.c1877045285@nixpkgs.nixlore.dev>
In-Reply-To: <278671@nixpkgs.nixlore.dev>
References: <278671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278671#issuecomment-1877045285
X-GitHub-Login: plietar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this increase the amount of crates built on non-embedded targets?

The only difference in behaviour I can see, is that when using `build library/std`, the buildPhase was missing a couple of crates, eg. `proc_macro` and `test`. However these eventually got built implicitly by the `install` command in the installPhase.
With this patch, all crates are built in `buildPhase`. The end result is the same though, and the set of files in both derivations is the same.
