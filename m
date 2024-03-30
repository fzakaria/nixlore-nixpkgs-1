From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: export minimum bash version for Nix
Date: Sat, 30 Mar 2024 11:19:40 +0000
Message-ID: <299490.c2028017654@nixpkgs.nixlore.dev>
In-Reply-To: <299490@nixpkgs.nixlore.dev>
References: <299490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299490#issuecomment-2028017654
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the main issue I see with this is how to keep that variable in sync with the check that `setup.sh` does itself, otherwise you'd run the risk of a future change silently breaking this feature again if we forget that the value is defined in two places.

We currently don't substitute any part of setup.sh (by default) AFAICT, the way to bring data in to that script is via environment variables, at which point the namespace pollution isn't solved at all. Doing string substitution on setup.sh is potentially possible, but that seems to make the whole thing a lot more complicated than it needs to be.
