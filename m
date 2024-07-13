From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: quodlibet-full
Date: Sat, 13 Jul 2024 09:07:07 +0000
Message-ID: <325537.c2226830692@nixpkgs.nixlore.dev>
In-Reply-To: <325537@nixpkgs.nixlore.dev>
References: <325537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325537#issuecomment-2226830692
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can be fixed by using patch https://github.com/quodlibet/quodlibet/pull/4358/files .
> 
> However, after that the test suite can't find various shared libs: https://gist.github.com/SFrijters/03805ad8d6894ec194987dab8895643d and I have not managed to fix those errors.

`distutils` is gone from the `stdlib` in Python 3.12, and upstream also fixed this issue in https://github.com/quodlibet/quodlibet/pull/4364.

However, those patches won't apply cleanly, so that would require even more patches... At this point, it would be reasonable to stick with Python 3.11 until a new Quod Libet release comes out. So, I think that your pull request https://github.com/NixOS/nixpkgs/pull/326051 is the way to go.
