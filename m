From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-configtool propagates some packages
Date: Fri, 08 Nov 2024 23:51:27 +0000
Message-ID: <354026.c2465911975@nixpkgs.nixlore.dev>
In-Reply-To: <354026@nixpkgs.nixlore.dev>
References: <354026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354026#issuecomment-2465911975
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve done some (pretty painful, `git bisect` is not great with this amount of merge commits) bisecting, and I think 6111416de7983c0918bb953778d226c71e4ae72c is a relevant commit here. Since this commit, `kdePackages.breeze-icons` contains `cups` in `propagated-user-env-packages`, which I hope we can agree shouldn’t happen.

(`kdePackages.breeze-icons` propagated `dbus` and `systemd` even before this commit, but at least dbus and systemd are generally likely to be already installed).
