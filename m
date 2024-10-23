From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: set color default to dark background
Date: Wed, 23 Oct 2024 17:49:41 +0000
Message-ID: <348776.c2433000822@nixpkgs.nixlore.dev>
In-Reply-To: <348776@nixpkgs.nixlore.dev>
References: <348776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348776#issuecomment-2433000822
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though I also don't agree with upstream that the default assumption should be a light background for the color choice, diverging from upstream with the magic change behavior introduced by the patch is IMHO not a good idea.

I would rather prefer to default to the dark color palette since this is the default in ttys and graphical terminals. Note that automatic coloring was enabled in #298947 so we are already not following upstream defaults here. The `ip` manpage clearly states that the `COLORFGBG` environment variable should be used to influence the color palette. We shouldn't put the burden on users to read the manpage if they cannot read the output of `ip` and don't know how to disable colors. We should ensure our defaults are sane though, and dark terminal backgrounds are in fact the default even if upstream disagrees.

Can anyone check how the dark palette colors look on a typical light background?
