From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unicode-paracode: 2.9 -> 3.2.1, make it work with Python 3.13, add test
Date: Mon, 30 Jun 2025 00:39:50 +0000
Message-ID: <420887.c3017359206@nixpkgs.nixlore.dev>
In-Reply-To: <420887@nixpkgs.nixlore.dev>
References: <420887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420887#issuecomment-3017359206
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The postFixup <...> to inject the UnicodeData.txt does not work anymore with the new version and has to be adapted.

That's right. It turns out I had `~/.unicode/UnicodeData.txt.gz` on my system, and that's the only reason I didn't get the warning with `nix run .#unicode-paracode -- z`.

@woffs, it sounds like you are on the case now, and I don't need to work further on this PR? (You are of course more than welcome to use it and the test I shared) I'm happy to leave figuring out how to fix the `postFixup` up to you, though I could also try to research it if necessary.

**Update:** This seems to be the relevant diff:

https://github.com/garabik/unicode/compare/v2.9...fa4fa6118d68c693ee14b97df6bf12d2fdbb37df#diff-2fcf76a4c3c75b1fb5288d83d62dd114dc556d16fba206ab35d38bfe294a2857L304-R363

Well, the link doesn't work as well as I hoped, but look around line 304 of the left side of `unicode` file.
