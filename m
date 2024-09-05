From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xanmod_stable fails to build with ZFS support.
Date: Thu, 05 Sep 2024 09:49:52 +0000
Message-ID: <338764.c2331090121@nixpkgs.nixlore.dev>
In-Reply-To: <338764@nixpkgs.nixlore.dev>
References: <338764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338764#issuecomment-2331090121
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's normal with ZFS – your kernel (6.10.5) is too new. You have to either:

  * wait for https://github.com/NixOS/nixpkgs/pull/339696 to be merged for Linux 6.10 support,
  * overlay newer ZFS on top of your nixpkgs (kind of annoying IME),
  * use LTS xanmod (that is, `pkgs.linuxPackages_xanmod`), but keep in mind that's Linux 6.6.
