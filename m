From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: deprecate lib.strings.{head,tail}
Date: Thu, 10 Apr 2025 10:10:02 +0000
Message-ID: <313144.c2792242894@nixpkgs.nixlore.dev>
In-Reply-To: <313144@nixpkgs.nixlore.dev>
References: <313144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313144#issuecomment-2792242894
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It seems there's one or two calls to `head` though `lib.strings.head` now (judging by the CI failures), although I couldn't spot them in nixpkgs even after some more extensive greps.~~

~~I don't suppose it'd be possible to get additional details about which attribute failed to eval from the CI? (or at least somehow get at the precise paths.json to replicate only have to inspect the same 10k chunk as failed in CI?)~~

Edit: my bad, was an oversight when rebasing the changes and not noticing the addition of `lib.strings.trim{,With}` which also uses `head`. Updated this to also use `lib.head` explicitly
