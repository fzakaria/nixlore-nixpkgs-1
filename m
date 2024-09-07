From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envision-unwrapped: 0-unstable-2024-07-03 -> 0-unstable-2024-09-06
Date: Sat, 07 Sep 2024 17:17:52 +0000
Message-ID: <340267.c2336077291@nixpkgs.nixlore.dev>
In-Reply-To: <340267@nixpkgs.nixlore.dev>
References: <340267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340267#issuecomment-2336077291
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, anyone know why @r-ryantm didn't work?
> 
> EDIT: I see you fixed the update script. Thanks!

1. the update script wasn't able to update cargo's git hashes
2. upstream now requires `git` at build time to determine some info about the build (causing build failure if `git` is not in PATH)
3. upstream added `openxr` as a (linked) dependency

You can also see the cargo lock issue in r-ryantm's logs: https://r.ryantm.com/log/envision-unwrapped/2024-09-02.log
