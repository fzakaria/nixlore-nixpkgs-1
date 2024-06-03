From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: install proper session .desktop files for both xorg and wayland
Date: Mon, 03 Jun 2024 09:32:44 +0000
Message-ID: <316239.c2144730461@nixpkgs.nixlore.dev>
In-Reply-To: <316239@nixpkgs.nixlore.dev>
References: <316239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316239#issuecomment-2144730461
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at this again, I'm afraid the `configFile` option should be deprecated too. But that could break the way some people configure their system, especially those who don't use home-manager (which can write `~/.config/qtile/config.py`).
We can't easily modify the session files that are now installed by the package, so the 'old' method isn't feasible I think.
I'm hoping others have ideas about this...? Perhaps a good solution would be a link to the provided config in the system-wide config dir ([qtile docs here](https://docs.qtile.org/en/stable/manual/config/index.html#configuration-lookup-order))?
