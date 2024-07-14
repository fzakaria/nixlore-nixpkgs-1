From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Sun, 14 Jul 2024 03:02:15 +0000
Message-ID: <308395.c2227177775@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#issuecomment-2227177775
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found this PR. First of all, thank you very much for your detailed notes here. I've last played simutrans over 12 years ago and would love to see this getting more attention. 

> * What is the purpose of `simutrans_binaries`? I think it should be renamed to `simutrans_unwrapped` or removed entirely. Do we need it? See also the initial PR body.

The convention here is that unwrapped versions are only provided if there are any use case where the user would want to use the unwrapped version. Furthermore, if the wrapper doesn't change any behavior and just fixes running the program, just provide the wrapped version. I think in simutrans' case, we can just remove that weird binaries passthru business.

> * Should we add additional XDG resources, such as a `.desktop` file? [Arch does this](https://gitlab.archlinux.org/archlinux/packaging/packages/simutrans/-/blob/main/simutrans.desktop?ref_type=heads).

Yup, that sounds useful. Lots of launchers use those to discover installed packages.

> * Should we just override the path behaviour and use proper XDG basedirs? The current behaviour is a compromise between the previous behaviour of this package (which overrode the default behaviour of the game; placing everything in`~/ .simutrans`) and the current default behaviour of the game (almost following XDG basedirs but not actually if the env vars are unset). It's unintuitive, but my best shot at "not changing behaviour". I strongly think it would be best to just obsolete the previous behaviour. Are there _any_ users that depend on the nixpkgs package for Simutrans and would even care about or be affected by such a change?

Well, I guess users will generally expect what upstream does here. On the other hand, since there are no open issues for simutrans and it is indeed quite outdated, it would be fair to say that not a lot of people use it. I would personally go with upstream but you as maintainer may decide. :smile:
