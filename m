From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Mon, 23 Oct 2023 08:07:55 +0000
Message-ID: <261848.c1774646095@nixpkgs.nixlore.dev>
In-Reply-To: <261848@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#issuecomment-1774646095
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> I think "empty list means "all"" is suboptimal. Disabling all formatters is a very reasonable use case. Can we maybe set the default to null and say null = all? Any other solution is also fine with me, but fixing this later will probably be a breaking change.

Not really, because we have to keep this in sync with upstream. Thus we can never guarantee that “disable all formatters” really disables them all. Thus there is no sense in making empty list mean disabling every formatter.
