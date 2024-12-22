From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stop setting $PAGER by default
Date: Sun, 22 Dec 2024 10:34:16 +0000
Message-ID: <361613.c2558409177@nixpkgs.nixlore.dev>
In-Reply-To: <361613@nixpkgs.nixlore.dev>
References: <361613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361613#issuecomment-2558409177
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git has very similar behavior, passing `FRX` unless `LESS` is set, cf. `core.pager` entry in `man git-config(1)`.

The NixOS module went from setting `PAGER='less -R'`, which I complained about some 4 years ago, to setting `PAGER=less` and `LESS=R`, which clobbered Git's default behavior, to using Less' `LESSKEYIN_SYSTEM` functionality to provide a default that will not prevent programs like Git from properly passing what they intend to be the default in the absence of affirmative action by the user to set `LESS` or `PAGER`.

I do think the problem in this case is with Jujutsu, it basically uses (in Bash terminology) `${PAGER:-less -FRX}` when it could instead use `LESS=${LESS:-FRX} ${PAGER:-less}`.
