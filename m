From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cbqn: 0.8.0 -> 0.9.0
Date: Mon, 21 Apr 2025 23:06:18 +0000
Message-ID: <393072.c2819674111@nixpkgs.nixlore.dev>
In-Reply-To: <393072@nixpkgs.nixlore.dev>
References: <393072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393072#issuecomment-2819674111
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really have an opinion on using `fetchSubmodules`, though actually using `git` for fetching can be slow and brittle – not sure. Maybe @AndersonTorres can describe why they implemented it as they did and whether it should or should not be changed?

Obscure things about reproducibility. I remember some specific, illustrative examples like the yuzu corpse.

- The issue of [vendoring dependencies](https://blogs.gentoo.org/mgorny/2021/02/19/the-modern-packagers-security-nightmare/) is an argument I employed against using `fetchSubmodules`.

- Further, there are caveats (somewhere around comments in Nixpkgs) about git not following certain assumptions, so that `.git` is a source of impurities. This is another reason to not rely on git metadata at all.

- Because of the above, I manually tracked these submodules and put them in their places, emulating the `fetchSubmodules` behavior.
