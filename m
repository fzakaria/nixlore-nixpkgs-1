From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Sun, 12 May 2024 18:20:08 +0000
Message-ID: <308395.c2106335655@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#issuecomment-2106335655
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is ready for review again. It's up-to-date with 124.0 and recent paksets, everything works (including the tutorial), and there aren't really any issues remaining. Several patches have been applied.

I'd like to see reviewers comment on the following:

- What is the purpose of `simutrans_binaries`? I think it should be renamed to `simutrans_unwrapped` or removed entirely. Do we need it? See also the initial PR body.
- Should we add additional XDG resources, such as a `.desktop` file? [Arch does this](https://gitlab.archlinux.org/archlinux/packaging/packages/simutrans/-/blob/main/simutrans.desktop?ref_type=heads).
- Should we just override the path behaviour and use proper XDG basedirs? The current behaviour is a compromise between the previous behaviour of this package (which overrode the default behaviour of the game; placing everything in`~/ .simutrans`) and the current default behaviour of the game (almost following XDG basedirs but not actually if the env vars are unset). It's unintuitive, but my best shot at "not changing behaviour". I strongly think it would be best to just obsolete the previous behaviour. Are there *any* users that depend on the nixpkgs package for Simutrans and would even care about or be affected by such a change?
