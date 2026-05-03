From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.systems.equals` is inefficient
Date: Sun, 03 May 2026 05:04:27 +0000
Message-ID: <421579.c4365436881@nixpkgs.nixlore.dev>
In-Reply-To: <421579@nixpkgs.nixlore.dev>
References: <421579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421579#issuecomment-4365436881
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And since gcc gets evaluated a bunch of times for bootstrapping this works out to be quite significant. One trivial thing we could do to mitigate this is at least compute it only once (at not 3 times with the same arguments).

Just tried this in #516034. It's not as meaningful as making `lib.systems.equals` saner, but it seems to account for most of the benefits in practice. pkgs.hello gets 20.44% less primops with changing gcc only, and 22.52% less primops with a smarter version of the function. Pretty good!
