From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release 23.11] searxng 2023-10-31 -> 2024-03-08; uwsgi 2.0.23 -> 2.0.24
Date: Sun, 07 Apr 2024 00:23:59 +0000
Message-ID: <301920.c2041250764@nixpkgs.nixlore.dev>
In-Reply-To: <301920@nixpkgs.nixlore.dev>
References: <301920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301920#issuecomment-2041250764
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @benaryorg can answer that, I added it as per the issue description.

I only included it in the workaround because otherwise the dependencies didn't align (i.e. `no python application found`) and an override would've caused package rebuilds.
Using `unstable.pkgs.searxng.override { inherit (pkgs) python3; }` seems to work nicely, so the *uwsgi* bump shouldn't be required, although as mentioned by others it probably wouldn't hurt, it being a [bugfix release with a reasonable changelog](https://uwsgi-docs.readthedocs.io/en/latest/Changelog-2.0.24.html), but that'd be one for the maintainers to decide IMHO.
