From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poke: 3.2 -> 4.0
Date: Fri, 05 Apr 2024 00:58:36 +0000
Message-ID: <300595.c2038559458@nixpkgs.nixlore.dev>
In-Reply-To: <300595@nixpkgs.nixlore.dev>
References: <300595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300595#issuecomment-2038559458
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin has been broken since [the update from 2.4 -> 3.2](https://github.com/NixOS/nixpkgs/commit/8bbe4ca114594d7902366ee6f3932151596744da), so I just marked it as broken for now.

It seems like we'll need to add back `autoreconfHook` which was originally required to fix the aarch64-darwin build: https://github.com/mmlb/home-manager-nixpkgs/commit/952c5269b39c31b47a5470c5db9b7fe6a1089675, but it looks like something changed in the update to 3.2 which breaks this - and I haven't been able to narrow down the problem.
