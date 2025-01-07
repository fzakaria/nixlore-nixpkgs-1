From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove with lib from meta, trivial cases
Date: Tue, 07 Jan 2025 19:20:37 +0000
Message-ID: <371874.r2535189477@nixpkgs.nixlore.dev>
In-Reply-To: <371874@nixpkgs.nixlore.dev>
References: <371874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371874#pullrequestreview-2535189477
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

NACK.

You are breaking modules and tests, left and right, some are channel blockers, others aren't.
I assume what you do is well-intended, but please pause for a minute.

The entirety of nixpkgs is more complex than something you can simply throw regex search and string replace against.
Multiple folks tried this again and again and almost always caused a fallout.

You can't just replace some parts, be it `with lib` or whatever, and then check whether `nil` is able to parse it.
That's just one small piece of a puzzle you may or may not see fully yet.

And while I have you here, please reconsider how you approach both pull-requests as author and as reviewer.
Contributing isn't about the numbers.
And reviewing is about more than just nitpicks.
And you do not need to spam `nixpkgs-review` under every PR.
We've had folks do this before and that did not end well.

Also note that there is, to my knowledge, no consensus for removing `with lib` in tiny scopes like `meta`.
