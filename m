From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: pytradfri overlay accidentally marked as broken
Date: Sun, 02 Feb 2025 14:38:37 +0000
Message-ID: <378834.c2629422844@nixpkgs.nixlore.dev>
In-Reply-To: <378834@nixpkgs.nixlore.dev>
References: <378834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378834#issuecomment-2629422844
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is not by accident, given that the test suite indicates API breakage with pydantic 2.x on 9.0.1, which home-assistant pins to. Upstream has merged pydantic 2.x compat in the meantime, but it doesn't apply cleanly to 9.0.1 and home-assistant tests break with a newer pytradri version.

That being said, if home-assistant uses it, they don't run the package tests either, so neither must we.

https://github.com/NixOS/nixpkgs/pull/378839
