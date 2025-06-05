From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Thu, 05 Jun 2025 19:36:22 +0000
Message-ID: <308395.c2945868579@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#issuecomment-2945868579
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made an executive decision on the XDG basedir thing and this is how it's going to work:

- If there is a `~/.simutrans` directory already, from an older version of this package we will default to using that.
- Else, we follow XDG basedir (which is **NOT** how the game "wants" to work by default)

This can be overridden by setting `SIMUTRANS_USERDIR=` and `SIMUTRANS_INSTALLDIR=` to empty strings. This will force the default behaviour of the executable, and cause it to prefer `~/simutrans` (notice the lack of a dot)
